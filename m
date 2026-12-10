Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928792;
	b=RcDO6RRfbu4Tu9iqcffbcB1PRTfC6KvDZdyVZ1mw8kMSD9yF2p+VtbFTyCMiZ08IFuU2
	 eYen3c8RbdbMAuaLLjCBLHdeym4hmAeYTNVuy8ZPM4kCHH3U4tDDXkxIN+vYJLVxwycpP
	 5u3vrh8zBgXeWikynrFKTg326Yr4h90lRceUTrrT7I3JnsCx92vfK0a5SyqMpOwMmZ2Hn
	 yR7IgArjVhNiwqsqhHzr+CFC5cnSG6Ra+4lUbhig5OS4APqijaiXqd2SSFPI4EfeXEYaH
	 R94rcrvbFEZR8LC372HwHMpdFapZJj38G8IdpfDT0yzdlXWmwdqVr4+QQ/rAW2kGHKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b4ZSbuPmq+JAFca8pkk1IU4UNpM33we75teIF+hz3zg=;
	b=z8JFOReaVMoBpso3I4ExvEd+ujSjAvzmtz74XpPzaxYFaFAVltBlcRNWUH22vKKg/QS1
	 9CwUPLf2GUswHzIALvBMsPCj3DiFtHcG5Gwy71nP6iVTNFtvXWutn6ZmgTcqQEA1sfEoN
	 07AgGAbk10iF0q19xmVgG+MbGgLcQmTP7VnHuT3f2S/+xA0L0sZlCLeph80nZko8qCqvT
	 TDHW2QDwY1zDMf9BF3bNWn0VK8X6hKWodHAT9WxI5pGrQNI8IZwmvAnsFcqKysO79zRmu
	 wXSAzfAri4ObnwCp18QXal84F3yvcaSzNhZN5+neO2dld8ykdNXC+AtjMy4d+H4Gtxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZNdbAZd;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4CD606A682
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 18:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA4CD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZNdbAZd
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso1250565e9.1
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 10:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796928789; x=1797533589; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b4ZSbuPmq+JAFca8pkk1IU4UNpM33we75teIF+hz3zg=;
        b=ZZNdbAZdHkqi+VvQnQb58sf1Ycf6joqRPQFSvJAUoYz+yQZuGieOpLwsrcnVwcOTgm
         cWQ5Q9YazlA7M5+5A2Pbft+Sdvqu8fpxUYSMzonVwiQyavUb44cVTgN1ght2p5JLinlI
         F328inDNuNfagD833EG6wiCBHhn9fL+DX7cbaBRAo7uN2+2cFAHAcJNUdx6fu5FSsT1i
         BLsbMqxrr6ezdvM+trXh1FWNF6KLyBK1qmCVab05+OiOgSpG1qCaJL/3IAgk5gyq+xwH
         rdxoYSUvmJHQrlA04qoSGgiEGIiRim5vG6KifUqRlY88jwnigJR0FCrkl2N93vth6GXT
         JDDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928789; x=1797533589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b4ZSbuPmq+JAFca8pkk1IU4UNpM33we75teIF+hz3zg=;
        b=ZEqWQlLDfMxcwL+gu5PxqejR5TJ9FL+w+5Ec2CObzLdRLiax0CushfJDLzX2E4J77n
         93R2vsm1kw/mExquSUWPG6MVUB/L8euxp4BM6reakDTzUcRZlHJR7FKbVotpM9qSCEP5
         1+8e8o9Ntg8kpGaCWzEOogRKbcC7a5uvfGvWAhsF2xYBm471S45weCbOS7jSXORWlKww
         qdy0pm/MTyGCeeYlTAMutQYot5g1kjS1PGbAKgJO0kak0KjIlbbvYB2ZVWJUgLm+Mmd2
         yxgo1nEG5iatn/7jJ8ZuEGCoDve9HtAXQi8UAcplm7BDl0uaAQD+daQfCvxRU103ijfc
         cuIg==
X-Forwarded-Encrypted: i=1; AL+hErG/TjVlO4N2fu3tWwYpBBmSuetKbC8HAt05NI0dSoLS11+jHdVc/ZoXFXX6cpPhYOpsoMU5SfhVQxDo0g8Cnw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/mYI26aDHTX6H67LdmXrZkfASEkwhOwpGIiPJfF0J4JFcwBzUi
	y8zKn0bNioOX+XuspQar/WLiH95KRWTM78mxlAYnmdMG8I+RNK9otY0q
X-Gm-Gg: AZFdTZdStsUYD9PmSXBWRQlrv3mNCgSB+72Mnb/DEJgN8KCTnkfldrqjzVrWNuVibo4
	NKmgbjooWoLzcvM5UT0n89GLO+uf4RguLCx0KJIS1MY8DRYJqkDkLKYfQJQUvZnhw+uXhouwzr5
	TZ2v2Zj6sk7Kt7f7DvW/q/L/y7fib/DHdxRQSEJEJ50oGMPFyhq9v5iuCDtrQQgDSnNJQIfL9LG
	98ukHsTl85D7fyQ4EQ3R83JJwY+BfY4NrSEyl5Go4krJiiUhr6OvQmF7kuzdfUNOfTz/qAjF/sf
	4dfPaMOoXVhnyirow5C9yysDYqOswZHyY/e16RaoJtdGWdv2NAUYSGrzARe6lIYN832+S1oRA7s
	wFBMmq02dTnylTNa4DAP82IDAzJNTpENxHob1o4IQDaY4vHstVcJrafggf6SnjdkFqj8UGOBlS7
	bcKTSv2wiudpuJ+yUea/Hj2x9yDJdXHxJkKGG8ZbSzX+lccuoN9JHssfJytKcMWNrk5mcidS71g
	LQTB7FdoWUijAKnMkLKYdc1Sg/QuHilYsJtDjSrMm1inYlWWL2kBRofVSwU8VacCqK7HqG1t1Zs
	zryOA6ew6uOOIFgF2tHIzZsG6fo84RieTBTjxj1tA2ueqkpFLGsY78Us
X-Received: by 2002:a05:600c:5565:b0:4bc:200a:b664 with SMTP id 5b1f17b1804b1-4bc279c5cd4mr3478685e9.2.1796928788942;
        Thu, 10 Dec 2026 10:53:08 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:58ac:63c1:646f:5db9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c66sm3641265e9.3.2026.12.10.10.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:53:08 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/2] vsock: Add an experimental BPF loader for the host
Date: Thu, 10 Dec 2026 19:52:54 +0100
Message-ID: <20261210185254.555018-3-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210185254.555018-1-stjepan.poljak@gmail.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Let the host load BPF programs into this kernel and read their ring
buffers, to trace the guest from the host with no agent or other
process in it. At boot, after the late initcalls, so that fentry and
fexit programs can get their BPF trampolines, and only if the command
line has bpf_loader.enable=1, a kernel thread connects to the host on
vsock port 191, or the reserved port bpf_loader.port gives. The host
sends requests over the connection and the thread answers each in turn:
a request is a bpf() command, run with kern_sys_bpf() as the kernel's
own light skeleton loaders do, with the buffers it points to carried
after the attr, or asks for a ring buffer's physical pages, which the
host then reads by itself, or closes an fd a bpf() command gave, to
detach and free what the host loaded. Kernel threads share their file
table, so the loader keeps track of the fds the host's commands
created, and closes, or gives the pages of, only those; it holds a
reference to each ring buffer the host reads until it closes the map's
fd. The protocol is in include/uapi/linux/vsock_bpf.h.

Tested with Hearth, a Rust VMM whose virtio-vsock device is the host
end of the connection: it loaded tp_btf, fentry and fexit programs and
printed what they wrote to their ring buffers.

Signed-off-by: Stjepan Poljak <stjepan.poljak@gmail.com>
---
 .../admin-guide/kernel-parameters.txt         |  16 +
 include/uapi/linux/vsock_bpf.h                |  78 +++++
 net/vmw_vsock/Kconfig                         |  11 +
 net/vmw_vsock/Makefile                        |   1 +
 net/vmw_vsock/bpf_loader.c                    | 308 ++++++++++++++++++
 5 files changed, 414 insertions(+)
 create mode 100644 include/uapi/linux/vsock_bpf.h
 create mode 100644 net/vmw_vsock/bpf_loader.c

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 0b3c140babd9..9b1973d3bb55 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -673,6 +673,22 @@ Kernel parameters
 
 			See Documentation/bpf/signing.rst
 
+	bpf_loader.enable=
+			[NET] With CONFIG_VSOCK_BPF_LOADER, set to 1 to let
+			the host load BPF programs into this kernel: at boot,
+			a kernel thread connects to the host over vsock and
+			runs the bpf() commands it sends. The host then runs
+			code in this kernel, so enable it only for a host you
+			trust.
+			Default: 0
+			See include/uapi/linux/vsock_bpf.h
+
+	bpf_loader.port=
+			[NET] The host's vsock port bpf_loader.enable=1
+			connects to, from 1 to 1023, a range only a privileged
+			process can bind with vhost-vsock.
+			Default: 191
+
 	bttv.card=	[HW,V4L] bttv (bt848 + bt878 based grabber cards)
 	bttv.radio=	Most important insmod options are available as
 			kernel args too.
diff --git a/include/uapi/linux/vsock_bpf.h b/include/uapi/linux/vsock_bpf.h
new file mode 100644
index 000000000000..f0dd87ef824b
--- /dev/null
+++ b/include/uapi/linux/vsock_bpf.h
@@ -0,0 +1,78 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+#ifndef _UAPI_LINUX_VSOCK_BPF_H
+#define _UAPI_LINUX_VSOCK_BPF_H
+
+/*
+ * The vsock BPF loader: the host loads BPF programs into the guest's
+ * kernel, and reads their ring buffers straight from guest memory.
+ *
+ * At boot, the guest kernel connects to the host on VSOCK_BPF_PORT, or
+ * the port its command line gives, if it enables the loader there. The
+ * host sends requests and the guest answers each in turn, each message
+ * a __le32 length and then a struct vsock_bpf_req from the host, or a
+ * struct vsock_bpf_reply from the guest. The host ends the exchange by
+ * closing the connection; what it loaded stays loaded, unless it closed
+ * the fds bpf() gave it.
+ */
+
+#include <linux/types.h>
+
+#define VSOCK_BPF_PORT		191
+
+/*
+ * The largest request the guest takes. The loader reads a request whole,
+ * with MSG_WAITALL, which vsock refuses for a read as large as the
+ * socket's receive buffer, 256 KiB by default: keep it below that.
+ */
+#define VSOCK_BPF_REQ_SIZE	65536
+
+/* Run one bpf() command, as the guest kernel itself would. */
+#define VSOCK_BPF_OP_BPF	1
+/*
+ * Get the physical pages of a BPF_MAP_TYPE_RINGBUF map whose fd the
+ * host's commands created. They stay the map's until the host closes its
+ * fd, and the host stops reading and writing them before it does.
+ */
+#define VSOCK_BPF_OP_RINGBUF	2
+/*
+ * Close an fd the host's commands created, which detaches a link and
+ * frees what nothing else holds. The host stops reading a ring buffer
+ * before it closes its map's fd.
+ */
+#define VSOCK_BPF_OP_CLOSE	3
+
+/*
+ * A buffer an OP_BPF attr points to: its address is put into the attr at
+ * attr_off, a multiple of 8 within the attr, as a __u64.
+ */
+struct vsock_bpf_buf {
+	__le32 attr_off;
+	__le32 len;
+};
+
+struct vsock_bpf_req {
+	__le32 op;
+	/* OP_BPF: the bpf() command. OP_RINGBUF, OP_CLOSE: the fd. */
+	__le32 arg;
+	/*
+	 * OP_BPF: data has nr_bufs struct vsock_bpf_buf, then attr_size
+	 * bytes of the union bpf_attr, then the buffers, in order. As with
+	 * bpf(), the attr may be shorter than the guest's, and longer if
+	 * the rest is zero.
+	 */
+	__le32 attr_size;
+	__le32 nr_bufs;
+	__u8 data[];
+};
+
+struct vsock_bpf_reply {
+	/* What bpf() returned: a new fd, say, or a negative errno. */
+	__le64 ret;
+	/*
+	 * OP_RINGBUF: ret addresses, of the consumer position page, the
+	 * producer position page and the data pages, in order.
+	 */
+	__le64 addrs[];
+};
+
+#endif /* _UAPI_LINUX_VSOCK_BPF_H */
diff --git a/net/vmw_vsock/Kconfig b/net/vmw_vsock/Kconfig
index 8e803c4828c4..98d2192e90d5 100644
--- a/net/vmw_vsock/Kconfig
+++ b/net/vmw_vsock/Kconfig
@@ -26,6 +26,17 @@ config VSOCKETS_DIAG
 
 	  Enable this module so userspace applications can query open sockets.
 
+config VSOCK_BPF_LOADER
+	bool "Let the host load BPF programs over vsock (EXPERIMENTAL)"
+	depends on VSOCKETS=y && BPF_SYSCALL
+	help
+	  At boot, connect to the host on vsock port 191 and run the bpf()
+	  commands it sends, to let the host trace this kernel: it reads
+	  the ring buffers of the programs it loads straight from memory.
+	  It is off unless the kernel command line has bpf_loader.enable=1.
+	  The host runs code in this kernel, so say N unless you trust
+	  it. The protocol is experimental.
+
 config VSOCKETS_LOOPBACK
 	tristate "Virtual Sockets loopback transport"
 	depends on VSOCKETS
diff --git a/net/vmw_vsock/Makefile b/net/vmw_vsock/Makefile
index 5da74c4a9f1d..d39f68e92b43 100644
--- a/net/vmw_vsock/Makefile
+++ b/net/vmw_vsock/Makefile
@@ -6,6 +6,7 @@ obj-$(CONFIG_VIRTIO_VSOCKETS) += vmw_vsock_virtio_transport.o
 obj-$(CONFIG_VIRTIO_VSOCKETS_COMMON) += vmw_vsock_virtio_transport_common.o
 obj-$(CONFIG_HYPERV_VSOCKETS) += hv_sock.o
 obj-$(CONFIG_VSOCKETS_LOOPBACK) += vsock_loopback.o
+obj-$(CONFIG_VSOCK_BPF_LOADER) += bpf_loader.o
 
 vsock-y += af_vsock.o af_vsock_tap.o vsock_addr.o
 vsock-$(CONFIG_BPF_SYSCALL) += vsock_bpf.o
diff --git a/net/vmw_vsock/bpf_loader.c b/net/vmw_vsock/bpf_loader.c
new file mode 100644
index 000000000000..3985b186b207
--- /dev/null
+++ b/net/vmw_vsock/bpf_loader.c
@@ -0,0 +1,308 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * vsock BPF loader: lets the host load BPF programs into this kernel, to
+ * trace it from outside, and read their ring buffers straight from
+ * memory. At boot, a kernel thread connects to the host and runs the
+ * bpf() commands it is sent through kern_sys_bpf(), as the kernel's own
+ * light skeleton loaders do; see include/uapi/linux/vsock_bpf.h.
+ *
+ * It is off unless the kernel command line says bpf_loader.enable=1;
+ * bpf_loader.port chooses another port in the reserved range, which,
+ * with vhost-vsock, only a privileged process on the host can listen on.
+ *
+ * The fds bpf() returns are the kernel thread's, and the host passes
+ * them back in later commands, and closes them when it is done. What it
+ * does not close stays loaded. Kernel threads share their file table, so
+ * the loader keeps track of the fds its commands created, and closes, or
+ * gives the pages of, only those. It does not check the fds the host
+ * names inside a bpf() attr.
+ */
+
+#include <linux/bpf.h>
+#include <linux/delay.h>
+#include <linux/fdtable.h>
+#include <linux/kthread.h>
+#include <linux/moduleparam.h>
+#include <linux/net.h>
+#include <linux/overflow.h>
+#include <linux/slab.h>
+#include <linux/vm_sockets.h>
+#include <linux/vsock_bpf.h>
+#include <linux/xarray.h>
+#include <net/af_vsock.h>
+#include <net/net_namespace.h>
+
+/* From kernel/bpf/syscall.c; see tools/lib/bpf/skel_internal.h. */
+int kern_sys_bpf(int cmd, union bpf_attr *attr, unsigned int size);
+
+static bool vsock_bpf_enable;
+module_param_named(enable, vsock_bpf_enable, bool, 0444);
+MODULE_PARM_DESC(enable, "Connect to the host at boot (default: no)");
+
+static uint vsock_bpf_port = VSOCK_BPF_PORT;
+module_param_named(port, vsock_bpf_port, uint, 0444);
+MODULE_PARM_DESC(port, "The host's port, 1 to 1023 (default: 191)");
+
+/* The host may not be listening yet: try for a few seconds. */
+#define CONNECT_TRIES		50
+#define CONNECT_DELAY_MS	100
+
+/*
+ * The fds the host's commands created, each holding xa_mk_value(0), or,
+ * for a ring buffer whose pages the host reads, its map, with a
+ * reference that keeps the pages until the host closes the fd.
+ */
+static DEFINE_XARRAY(vsock_bpf_fds);
+
+static int vsock_bpf_recv(struct socket *sock, void *buf, size_t len)
+{
+	struct kvec iov = { buf, len };
+	struct msghdr msg = {};
+	int ret = kernel_recvmsg(sock, &msg, &iov, 1, len, MSG_WAITALL);
+
+	return ret == len ? 0 : ret < 0 ? ret : -EPIPE;
+}
+
+static int vsock_bpf_send(struct socket *sock, void *buf, size_t len)
+{
+	struct kvec iov = { buf, len };
+	struct msghdr msg = {};
+	int ret = kernel_sendmsg(sock, &msg, &iov, 1, len);
+
+	return ret == len ? 0 : ret < 0 ? ret : -EPIPE;
+}
+
+/*
+ * Runs the bpf() command, with the buffers that follow the attr in the
+ * request, whose addresses go into the attr where the request says.
+ */
+static long vsock_bpf_run(struct vsock_bpf_req *req, unsigned int len)
+{
+	struct vsock_bpf_buf *bufs = (struct vsock_bpf_buf *)req->data;
+	u32 attr_size = le32_to_cpu(req->attr_size);
+	u32 nr_bufs = le32_to_cpu(req->nr_bufs);
+	u8 *end = (u8 *)req + len, *attr_in, *buf;
+	union bpf_attr attr = {};
+	u32 i;
+
+	if (size_add(array_size(nr_bufs, sizeof(*bufs)), attr_size) >
+	    end - req->data)
+		return -EINVAL;
+	/* The attr follows the descriptors, and the buffers follow it. */
+	attr_in = (u8 *)&bufs[nr_bufs];
+	buf = attr_in + attr_size;
+
+	/* As with bpf(), fields this kernel does not have must be unset. */
+	if (attr_size > sizeof(attr) &&
+	    memchr_inv(attr_in + sizeof(attr), 0, attr_size - sizeof(attr)))
+		return -E2BIG;
+	memcpy(&attr, attr_in, min_t(u32, attr_size, sizeof(attr)));
+
+	for (i = 0; i < nr_bufs; i++) {
+		u32 off = le32_to_cpu(bufs[i].attr_off);
+		u32 buf_len = le32_to_cpu(bufs[i].len);
+		u64 addr = (unsigned long)buf;
+
+		if (off % sizeof(addr) || (u64)off + sizeof(addr) > attr_size ||
+		    buf_len > end - buf)
+			return -EINVAL;
+		if (off + sizeof(addr) > sizeof(attr))
+			return -E2BIG;
+		memcpy((u8 *)&attr + off, &addr, sizeof(addr));
+		buf += buf_len;
+	}
+	return kern_sys_bpf(le32_to_cpu(req->arg), &attr, sizeof(attr));
+}
+
+/* Keeps track of the fd a bpf() command created, if it did. */
+static long vsock_bpf_own(u32 cmd, long fd)
+{
+	int err;
+
+	switch (cmd) {
+	case BPF_MAP_CREATE:
+	case BPF_MAP_GET_FD_BY_ID:
+	case BPF_PROG_LOAD:
+	case BPF_BTF_LOAD:
+	case BPF_LINK_CREATE:
+	case BPF_RAW_TRACEPOINT_OPEN:
+		break;
+	default:
+		return fd;
+	}
+	if (fd < 0)
+		return fd;
+	err = xa_err(xa_store(&vsock_bpf_fds, fd, xa_mk_value(0), GFP_KERNEL));
+	if (err) {
+		close_fd(fd);
+		return err;
+	}
+	return fd;
+}
+
+/*
+ * Gives the physical addresses of a ring buffer's pages, in the order of
+ * its mmap(), in a reply of its own, as long as they need. The map
+ * reference is kept, so that the pages stay while the host reads them,
+ * until it closes the map's fd.
+ */
+static long vsock_bpf_ringbuf(int fd, struct vsock_bpf_reply **replyp,
+			      u32 *reply_len)
+{
+	struct vsock_bpf_reply *reply = NULL;
+	struct page **pages = NULL;
+	struct bpf_map *map;
+	void *old;
+	int i, n;
+
+	if (!xa_load(&vsock_bpf_fds, fd))
+		return -EBADF;
+	map = bpf_map_get(fd);
+	if (IS_ERR(map))
+		return PTR_ERR(map);
+	/* A map that gives its pages has a fixed number of them. */
+	n = bpf_map_get_pages(map, NULL, 0);
+	if (n < 0)
+		goto err;
+	pages = kvmalloc_array(n, sizeof(*pages), GFP_KERNEL);
+	reply = kvmalloc(struct_size(reply, addrs, n), GFP_KERNEL);
+	if (!pages || !reply) {
+		n = -ENOMEM;
+		goto err;
+	}
+	bpf_map_get_pages(map, pages, n);
+	old = xa_store(&vsock_bpf_fds, fd, map, GFP_KERNEL);
+	if (xa_is_err(old)) {
+		n = xa_err(old);
+		goto err;
+	}
+	/* Asked again: keep one reference. */
+	if (old && !xa_is_value(old))
+		bpf_map_put(old);
+
+	for (i = 0; i < n; i++)
+		reply->addrs[i] = cpu_to_le64(page_to_phys(pages[i]));
+	kvfree(pages);
+	*replyp = reply;
+	*reply_len = struct_size(reply, addrs, n);
+	return n;
+err:
+	kvfree(reply);
+	kvfree(pages);
+	bpf_map_put(map);
+	return n;
+}
+
+/*
+ * Closes an fd the host's commands created, and drops the reference kept
+ * on a ring buffer's map. No other: the kernel threads share their file
+ * table.
+ */
+static long vsock_bpf_close(int fd)
+{
+	void *entry = xa_erase(&vsock_bpf_fds, fd);
+
+	if (!entry)
+		return -EBADF;
+	if (!xa_is_value(entry))
+		bpf_map_put(entry);
+	return close_fd(fd);
+}
+
+static void vsock_bpf_serve(struct socket *sock, struct vsock_bpf_req *req)
+{
+	struct vsock_bpf_reply ret_only, *reply;
+	__le32 len;
+	u32 n, reply_len;
+	long ret;
+	int err;
+
+	/* Until the host closes the connection, or sends garbage. */
+	while (!vsock_bpf_recv(sock, &len, sizeof(len))) {
+		n = le32_to_cpu(len);
+		if (n < sizeof(*req) || n > VSOCK_BPF_REQ_SIZE ||
+		    vsock_bpf_recv(sock, req, n))
+			return;
+
+		/* Only OP_RINGBUF replies with more than ret. */
+		reply = &ret_only;
+		reply_len = sizeof(*reply);
+		if (le32_to_cpu(req->op) == VSOCK_BPF_OP_BPF)
+			ret = vsock_bpf_own(le32_to_cpu(req->arg),
+					    vsock_bpf_run(req, n));
+		else if (le32_to_cpu(req->op) == VSOCK_BPF_OP_RINGBUF)
+			ret = vsock_bpf_ringbuf(le32_to_cpu(req->arg), &reply,
+						&reply_len);
+		else if (le32_to_cpu(req->op) == VSOCK_BPF_OP_CLOSE)
+			ret = vsock_bpf_close(le32_to_cpu(req->arg));
+		else
+			ret = -EOPNOTSUPP;
+		reply->ret = cpu_to_le64(ret);
+
+		len = cpu_to_le32(reply_len);
+		err = vsock_bpf_send(sock, &len, sizeof(len)) ?:
+		      vsock_bpf_send(sock, reply, reply_len);
+		if (reply != &ret_only)
+			kvfree(reply);
+		if (err)
+			return;
+	}
+}
+
+static int vsock_bpf_thread(void *unused)
+{
+	struct sockaddr_vm addr = {
+		.svm_family = AF_VSOCK,
+		.svm_cid = VMADDR_CID_HOST,
+		.svm_port = vsock_bpf_port,
+	};
+	struct vsock_bpf_req *req;
+	struct socket *sock;
+	int i, err = 0;
+
+	/* Nothing does DMA from it: it may be anywhere. */
+	req = kvmalloc(VSOCK_BPF_REQ_SIZE, GFP_KERNEL);
+	if (!req)
+		goto out;
+
+	for (i = 0; i < CONNECT_TRIES; i++) {
+		err = sock_create_kern(&init_net, AF_VSOCK, SOCK_STREAM, 0, &sock);
+		if (err)
+			goto out;
+		err = kernel_connect(sock, (struct sockaddr_unsized *)&addr,
+				     sizeof(addr), 0);
+		if (!err)
+			break;
+		sock_release(sock);
+		msleep(CONNECT_DELAY_MS);
+	}
+	if (err) {
+		pr_info("vsock-bpf: no loader on the host's port %u (%d)\n",
+			vsock_bpf_port, err);
+		goto out;
+	}
+
+	vsock_bpf_serve(sock, req);
+	sock_release(sock);
+out:
+	kvfree(req);
+	return 0;
+}
+
+/*
+ * After the late initcalls: fentry and fexit programs attach through a
+ * BPF trampoline, and the x86 JIT sizes trampolines in a page it
+ * allocates in a late initcall.
+ */
+static int __init vsock_bpf_init(void)
+{
+	if (!vsock_bpf_enable)
+		return 0;
+	if (!vsock_bpf_port || vsock_bpf_port > LAST_RESERVED_PORT) {
+		pr_err("vsock-bpf: port %u is not in 1..%u\n", vsock_bpf_port,
+		       LAST_RESERVED_PORT);
+		return -EINVAL;
+	}
+	return PTR_ERR_OR_ZERO(kthread_run(vsock_bpf_thread, NULL, "vsock-bpf"));
+}
+late_initcall_sync(vsock_bpf_init);
-- 
2.53.0

