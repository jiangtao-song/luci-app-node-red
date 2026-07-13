'use strict';
'require view';
'require form';
'require rpc';
'require ui';

var rpcStatus = rpc.declare({
	object: 'luci.node-red',
	method: 'status',
	expect: { running: false }
});
var rpcStart = rpc.declare({ object: 'luci.node-red', method: 'start' });
var rpcStop = rpc.declare({ object: 'luci.node-red', method: 'stop' });

return view.extend({
	load: () => rpcStatus(),
	render: function (stat) {
		let m = new form.Map('node-red', _('Node-RED'));
		let sec = m.section(form.NamedSection, 'cfg', 'global', _('基础配置'));

		sec.option(form.Flag, 'enable', _('开机自启')).rmempty = false;
		sec.option(form.Value, 'port', _('监听端口')).default = '1880';

		let ctrlRow = E('div', { class: 'cbi-section' },
			E('div', { class: 'cbi-value' },
				E('div', { class: 'cbi-value-title' }, _('服务操作')),
				E('div', { class: 'cbi-value-field' },
					stat.running
						? E('button', { class: 'btn danger', click: () => rpcStop().then(() => location.reload()) }, _('停止服务'))
						: E('button', { class: 'btn success', click: () => rpcStart().then(() => location.reload()) }, _('启动服务'))
				)
			)
		);
		return m.render().then(html => html + ctrlRow);
	}
});
