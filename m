Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932093;
	b=XOM7lp5tpasU8UyotBrwvl9wVwL5LXNtSxh44dJGbL4OpdkVmqGqvyt4uRiWeCONnEY9
	 Avt2AtxU+WeSG1JxdesXeD7Jh1zHRlo6lcbmVsGW7BtfUcxwAvDdGMqYsJRSWo0smaoHJ
	 cY/pcyiGSmouHr45F24+4L04dZstpw0FFPZxOH1UnD1dXUssESCdtFKz+LBWVTdHMWdpR
	 g5Y79Owh24Yq5ZgFi0CwOSWGu+JJUfePUV5I+0qkMNTcclnGaCfBQWcPNksF5tri9mUZW
	 wl9/i2r8r4GCsOd8rNYicpzMm5ZTBLrs/2OJEsIp6JZRZevDPB+iqLmpqsieDaBIDHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932093;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=/1UH7EslroMZYHdO9Nix//qY8qAPSi/6zmPVUf6g+k0=;
	b=GupcCQKit5WgsumJCFhOC3dgQsDwEduhC7RzFpAST/54q2bloY/MvjIqYb9HG/imusVE
	 h1WvYWZ/onUhkRj5yf2f6INFeAdlPxNcAzcUXMhMqLDtr118Q2nqZWFMi9R0uMydbLGGh
	 iDJNDKyBXk2CEjuLN9xmn5zxxpNnSANO8uNeagE4z5N8iUAIXcIM6qBmVBbJeQgaszwCM
	 bcmiH+/QOWbCs2ajpa5pl4wttrGTfnGWiWBs6ix/W3Ht9XBE8ycuzgxdmv0sUXcRP2wSF
	 k3e3MyhIqQ5Lj1lRbtYMx8f6bp7xZ2tAMKx5GFBzmDsuB/Hd7iGJx/lX2d5GwTzVZLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/jK7wwc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3A9606A31A;
	Thu, 10 Dec 2026 19:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/jK7wwc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFEC61F00936;
	Thu, 10 Dec 2026 19:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932092;
	bh=/1UH7EslroMZYHdO9Nix//qY8qAPSi/6zmPVUf6g+k0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=O/jK7wwcxyHeNrfF8rcvOrDpyQjko/sL+BETvEgbxKeQOekmf+lnJaiIB58BNUy5s
	 Llpb/p0CkwkJ8Z43FGgVk/tjBO6NTktiguEOKhueg/kq3G0wfds4KJVd7i4mnISeaX
	 rgatnst+HPMxFdUrnUy1wRyN54bHyhdzttsO/kmWkFOQ2pA/1VwDPqT9Z72PP4tQKC
	 Zo/Eh6KHhyE+AP4cHmxeieihBAGPzVIGebkH3JpkTToaDfzmxa7vYvZkxenxfGX2Qq
	 O7rd+yvFz98R9aWZpZtuLWbSeEojloNHNMUX1nZmLw8XitTrGgW5yB/o/OXcMOxGcB
	 /RL2JYqRuTxYQ==
Content-Type: multipart/mixed; boundary="===============6769736720014774599=="
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <d704a32aabdbfd8a9c9a6fbc301be0ea9310d421020dfa56e02ddecf36fad354@mail.kernel.org>
In-Reply-To: <20261210185254.555018-3-stjepan.poljak@gmail.com>
References: <20261210185254.555018-3-stjepan.poljak@gmail.com>
Subject: Re: [RFC PATCH 2/2] vsock: Add an experimental BPF loader for the host
From: bot+bpf-ci@kernel.org
To: stjepan.poljak@gmail.com,sgarzare@redhat.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org
Cc: eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,bobbyeshleman@meta.com,stefanha@redhat.com,mst@redhat.com,joelagnelf@nvidia.com,davem@davemloft.net,edumazet@kernel.org,kuba@kernel.org,pabeni@redhat.com,horms@kernel.org,bpf@vger.kernel.org,netdev@vger.kernel.org,virtualization@lists.linux.dev,kvm@vger.kernel.org,linux-doc@vger.kernel.org,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 10 Dec 2026 19:48:09 +0000 (UTC)

--===============6769736720014774599==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> vsock: Add an experimental BPF loader for the host

TL;DR:
- New vsock_bpf.h uapi header has no MAINTAINERS F: entry, so changes won't
  reach vsock maintainers
- Initcall comment cites a stale x86 JIT reason; init_trampolines() is the
  real dependency (code works)

> diff --git a/include/uapi/linux/vsock_bpf.h b/include/uapi/linux/vsock_bpf.h
> new file mode 100644
> index 000000000000..f0dd87ef824b
> --- /dev/null
> +++ b/include/uapi/linux/vsock_bpf.h
> @@ -0,0 +1,78 @@
> +/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
> +#ifndef _UAPI_LINUX_VSOCK_BPF_H
> +#define _UAPI_LINUX_VSOCK_BPF_H

The "VM SOCKETS (AF_VSOCK)" entry in MAINTAINERS lists each vsock uapi
header by name (include/uapi/linux/vm_sockets.h, vm_sockets_diag.h,
vsockmon.h), and only net/vmw_vsock/ by directory.

The new include/uapi/linux/vsock_bpf.h matches no F: pattern, so
get_maintainer.pl will not route later changes to this ABI to the vsock
maintainers or lists.

Should an F: line be added for it?

[ ... ]

> diff --git a/net/vmw_vsock/bpf_loader.c b/net/vmw_vsock/bpf_loader.c
> new file mode 100644

[ ... ]

> +/*
> + * After the late initcalls: fentry and fexit programs attach through a
> + * BPF trampoline, and the x86 JIT sizes trampolines in a page it
> + * allocates in a late initcall.
> + */
> +static int __init vsock_bpf_init(void)

This comment gives a reason that does not hold in this tree.
arch_bpf_trampoline_size() in arch/x86/net/bpf_jit_comp.c allocates nothing
("No image: emit_code() counts."), and arch/x86/net/ has no initcall.

Commit 71531b583c94 ("bpf, x86: Count the size of a trampoline, do not emit
it") removed the scratch page that commit 29fcf9ce4bbd had added.

The late-initcall dependency that fentry/fexit actually have is
init_trampolines() in kernel/bpf/trampoline.c:

    late_initcall(init_trampolines);

It initialises trampoline_key_table, trampoline_ip_table and the
trampoline_locks mutexes.  late_initcall_sync still runs after it, so the
code works, but the comment names an x86-only cause.

Could the comment name init_trampolines() instead?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48625462219
--===============6769736720014774599==--
