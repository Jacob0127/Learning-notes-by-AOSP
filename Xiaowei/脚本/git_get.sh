#!/bin/bash

# ==========================================
# 颜色格式化输出
# ==========================================
RED="\033[0;31m"
YELLOW="\033[1;33m"
GREEN="\033[0;32m"
NO_COLOR="\033[0m"

warn_debug=true # 设置为 true 可以打印更多信息

die() {
	echo -e "==> ${RED}${@}${NO_COLOR}"
	exit 1
}

warn() {
	if [[ "$warn_debug" = true ]]; then
		echo -e "==> ${YELLOW}${@}${NO_COLOR}"
	fi
}

good() {
	echo -e "==> ${GREEN}${*}${NO_COLOR}"
}

# ==========================================
# 获取环境信息 (Android版本 / 芯片 / 平台)
# ==========================================
get_env_info() {
	local rootdir=$(git rev-parse --show-toplevel 2>/dev/null)
	[ -z "$rootdir" ] && rootdir=$(pwd)

	# Tree root in case the script runs inside a nested repo such as SYS/
	local tree=$rootdir
	while [ "$tree" != "/" ] && [ ! -f "$tree/version.txt" ]; do
		tree=$(dirname "$tree")
	done
	[ ! -d "$tree" ] && tree=$rootdir

	local target_project=""
	if [ -n "$(git -C "$rootdir" branch --show-current 2>/dev/null)" ]; then
		target_project=$(git -C "$rootdir" branch --show-current 2>/dev/null)
	elif [ -f "$tree/jzhk_current_env" ]; then
		target_project=$(sed -n 's/^target_project *= *//p' "$tree/jzhk_current_env" | head -n 1)
	fi

	local android_ver=""
	local prop
	for prop in $tree/SYS/out_system/target/product/*/system/build.prop; do
		[ -f "$prop" ] || continue
		android_ver=$(sed -n 's/^ro\.build\.version\.release=//p' "$prop" | head -n 1)
		[ -n "$android_ver" ] && break
	done
	if [ -z "$android_ver" ] && [ -f "$tree/version.txt" ]; then
		android_ver=$(awk '/^SYS$/{getline; print; exit}' "$tree/version.txt" | grep -oE 'SPRDROID[0-9]+' | grep -oE '[0-9]+' | head -n 1)
	fi
	if [ -z "$android_ver" ]; then
		android_ver=$(basename "$tree" | sed -n 's/.*[Ss][Pp][Rr][Dd]\([0-9][0-9]*\).*/\1/p')
	fi
	if [ -z "$android_ver" ] && command -v adb >/dev/null 2>&1 && adb get-state >/dev/null 2>&1; then
		android_ver=$(adb shell getprop ro.build.version.release 2>/dev/null | tr -d '\r')
	fi

	local chip=""
	local project_mk="$tree/jzhk/mk/${target_project}.mk"
	if [ -n "$target_project" ] && [ -f "$project_mk" ]; then
		chip=$(sed -n 's/^jzhk_source_project *= *\([a-z0-9]*\).*/\1/p' "$project_mk" | head -n 1)
	fi
	if [ -z "$chip" ]; then
		chip=$(ls -d $tree/KERNEL/*/devices/*/ums*_arm64 2>/dev/null | head -n 1 | xargs -r basename | sed 's/_arm64$//')
	fi
	if [ -z "$chip" ] && command -v adb >/dev/null 2>&1 && adb get-state >/dev/null 2>&1; then
		chip=$(adb shell getprop ro.board.platform 2>/dev/null | tr -d '\r')
	fi

	local platform=""
	if [ -n "$chip" ]; then
		platform=$(ls -d $tree/KERNEL/*/devices/*/${chip}_*_arm64 2>/dev/null | head -n 1 | awk -F/ '{print $(NF-1)}')
	fi
	local mk_config=""
	if [ -f "$project_mk" ]; then
		mk_config=$(sed -n 's/^JZHK_MK_CONFIG *= *//p' "$project_mk" | head -n 1)
	fi
	if [ -z "$platform" ] && [ -n "$mk_config" ]; then
		platform=$(grep -h '^CONFIG_SOC_ID=' $tree/jzhk/driver/mk_config/$mk_config/*_defconfig 2>/dev/null | head -n 1 | cut -d'"' -f2)
	fi
	if [ -z "$platform" ] && command -v adb >/dev/null 2>&1 && adb get-state >/dev/null 2>&1; then
		platform=$(adb shell getprop ro.board.platform 2>/dev/null | tr -d '\r')
	fi

	echo "A${android_ver:-unknown}_${chip:-chip_unknown}_${platform:-plat_unknown}"
}

# ==========================================
# 主功能
# ==========================================
git_get () 
{ 
	local commitId=$1;
	local rootdir=$(pwd);
	local base_path=$2;
	test -z ${commitId} && die "请提供 Commit ID! 用法: ./git_get.sh <commit_id> [输出目录]";
	test -z $base_path && base_path="patch";

    # 获取环境信息
    local env_info=$(get_env_info)
    warn "当前环境信息: ${env_info}"

    # 提取 Commit 标题作为文件夹名
	local commit_msg=$(git log -1 $commitId --format=%s)
    
    # 过滤非法字符并替换空格
    local safe_name=$(echo "$commit_msg" | sed "s# ##g" | sed 's#<#\[#g' | sed 's#>#\]#g' | sed 's#|#_#g' | sed 's#/#_#g' | sed 's#\\#_#g' | sed 's#:#_#g' | sed 's#\*#_#g' | sed 's#\?#_#g' | sed 's#"#_#g' | sed "s#'#_#g")
    
    # 组合最终的输出目录: patch/A17_ums512_sharkl5pro_修复bug
    local path="${base_path}/${env_info}_${safe_name}"
	
	warn "该指令必须运行在 git 的主目录上!!!!!!";
    
    # 遍历该 commit 涉及的文件
	for file in $(git show ${commitId} --format=%n --name-only  );
	do
        [ -z "$file" ] && continue

		good "处理文件: $file";
        
        # 提取新文件
		mkdir -p "${path}/new/$(dirname $file)"
		git show ${commitId}:$file > "${path}/new/$file" 2>/dev/null
        
        # 获取文件状态 (A: 新增, M: 修改, D: 删除)
		local status=$(git show --format=%n ${commitId} --name-status -- ${file} | awk 'NF{print $1; exit}')
        
		if [ "$status" == "M" ]; then
            # 如果是修改，需要提取上一个版本的旧文件
			local last_commit_id=$(git log --format=%H --follow -- $file | grep -A1 -w $commitId | tail -1)
            
            # 如果找不到精确的上一个 commit (比如是 merge 节点)，取当前节点的父节点
            if [ -z "$last_commit_id" ]; then
                last_commit_id="${commitId}^"
            fi
            
            mkdir -p "${path}/old/$(dirname $file)"
            git show ${last_commit_id}:$file > "${path}/old/$file" 2>/dev/null
		fi
	done

    # 生成格式化 patch 文件
	git format-patch -1 ${commitId} -o "${path}"
	good "===> Patch 及相关文件已保存至: ${path}"
}

# 调用函数
git_get "$1" "$2"