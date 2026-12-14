'use strict';

function reply(obj) {
	print(obj, '\n');
	exit(0);
}

let action = ARGV[0] ?? 'status';

// 状态查询：永远返回空闲 + 空版本号，前端拿不到任何新版本信息
if (action == 'status') {
	reply({
		ok: true,
		state: 'idle',
		step: 0,
		total: 5,
		percent: 0,
		version: '',
		message: '在线升级已禁用',
		log: ''
	});
}

// 启动升级：直接拒绝，不执行任何升级逻辑
if (action == 'start') {
	reply({ ok: false, error: '在线升级已禁用，请通过重新编译固件来更新' });
}

// 其他未知操作
reply({ ok: false, error: '未知操作' });
