Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938669;
	b=JLDCGLFCdUuMwW70uBqr+CaqPuWltqX0C6B5sZHtq+xTql4izwqj/vHVoBXRZcUkdnmj
	 O/J2GrJ7Ag581VLbkzjH77+o83ClJvqIUyNXnfDjSuvPPqjFDdBnAx+B1gd5Xqtz/5AYO
	 lqYy2O9V5Ht/dBfM71lB28mlS+QqZ9uqbpNNqRNgJpCogNxzXWIIDTrLkhCjjXzP2K9BL
	 60/38AzElCGdb+NeC7AUpfh40Wsnr2OYlImNWKefnvHUiCBcZk+kTM155p01rLV8E5KrB
	 Fu23kIUJ+qgfcBpEioRJOliNCq5DX9XO9yM7wOrDLiHUWN/sEGDT/CpFo3dY+gARq/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938669;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=Ch81eroVHDv4n9hD84pZXaIYabgwtRJgg6BMn/gz+Qo=;
	b=GZ4yzCyAIUNVZh64/7ZgvTQffDz4SBRtNp6hlO4C6wKROtJcdaf/dD2m3Fwsr7OXjiBD
	 XZ0aKZOvBbxs/A+zxILVMDaUQOAI7HMei69ZN2gLhqDI6iOYoGS6JClaf1/zvaBITWOs+
	 KzG6zH1rAQca9mjgDEFa8aNYJW3s9L5lTGbNhlRKCohObpcGAftTwYL7VlIXQgF8BXIhx
	 2cLwkY4u/qcY437C1eMVNYXXZ+XimZ5xvLjPApk8mnMq4lPnpKOMYsIIfh9tQmJECWHrB
	 cx4jCePx6dibX+VU4QD+R/6ijU2VUghRerCTXdYp21ltR7fgTAzuMVAUQdAG1WScg8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hp6lHheX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A5B606A31A
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 21:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A5B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hp6lHheX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796938668;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ch81eroVHDv4n9hD84pZXaIYabgwtRJgg6BMn/gz+Qo=;
	b=Hp6lHheXHdRdplmSWD3t7xnCjmbxqfmhOZFCHOYJ/r7E5ETNq1suMePkHVm9i2ABf5lwWu
	QU76me4CZw1f9oOqg34AuL8Y0oyHMBBU/HJMoNPWIT0SNWpt+CB01qfxkUHoeTdpgDrExD
	jhtQ63rwG+u5ZHKUL/40JJnll5srkYA=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-571-rP-B1DXBPZWv62PtpbwPqg-1; Thu,
 10 Dec 2026 21:37:44 +0000
X-MC-Unique: rP-B1DXBPZWv62PtpbwPqg-1
X-Mimecast-MFC-AGG-ID: rP-B1DXBPZWv62PtpbwPqg_1796938661
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 86FFF180035E;
	Thu, 10 Dec 2026 21:37:40 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 5059030002D3;
	Thu, 10 Dec 2026 21:37:39 +0000 (UTC)
Date: Thu, 10 Dec 2026 16:37:38 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Stjepan Poljak <stjepan.poljak@gmail.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, bpf@vger.kernel.org,
	netdev@vger.kernel.org, virtualization@lists.linux.dev,
	kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the
 guest
Message-ID: <20261210213738.GC401640@shajnocz.csb>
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
In-Reply-To: <20261210185254.555018-1-stjepan.poljak@gmail.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: HGrggwu54Q6raiMc2ekOJH9UU-tnf11WTylogVoH2Oo_1796938661
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 10, 2026 at 07:52:52PM +0100, Stjepan Poljak wrote:
> This series lets a VMM trace a guest kernel with BPF from the host. The
> host sends bpf() commands over vsock, a loader built into the guest
> kernel runs them, and the host reads the programs' ring buffers
> straight from guest memory. Nothing runs in guest userspace, and events
> cost the guest no exits and no copies.
> 
> At boot, after the late initcalls, and if the command line has
> bpf_loader.enable=1, a kernel thread connects to the host on vsock port
> 191 and answers requests in turn: run a bpf() command through
> kern_sys_bpf(), as the light skeletons do; give a ring buffer's pages;
> or close an fd a command returned. The protocol is in
> include/uapi/linux/vsock_bpf.h.
> 
> For example, to load an empty fentry program, Hearth sends a le32
> length of 164, then this request:
> 
>    off  field                     value
>      0  op                        1    VSOCK_BPF_OP_BPF
>      4  arg                       5    BPF_PROG_LOAD
>      8  attr_size                 112
>     12  nr_bufs                   2
>     16  bufs[0].attr_off, .len    8, 16    insns
>     24  bufs[1].attr_off, .len    16, 4    license
>     32  attr: prog_type           26   BPF_PROG_TYPE_TRACING
>           insn_cnt                2
>           insns, license          0    filled in by the guest
>           expected_attach_type    24   BPF_TRACE_FENTRY
>           attach_btf_id           the BTF ID of the traced function
>    144  buffer 0                  r0 = 0; exit
>    160  buffer 1                  "GPL"
> 
> The loader copies the attr into a zeroed union bpf_attr, points insns
> and license at the buffers, and calls kern_sys_bpf(). A shorter attr
> reads as zeroes, and a longer one is taken if its tail is zero, as with
> bpf().
> 
> A whole session, for one tp_btf program that writes each exec's comm
> to a ring buffer:
> 
>   host (VMM)                              guest
>                                           kthread: connect(2, 191)
>             <---- vsock REQUEST ---------
>             ----- vsock RESPONSE ------->
>   BPF_MAP_CREATE, RINGBUF 64 KiB  ------>  kern_sys_bpf()
>             <---- map_fd ----------------
>   OP_RINGBUF map_fd  ------------------->  bpf_map_get_pages(),
>                                            keeps a map reference
>             <---- 18 page addresses -----
>   BPF_PROG_LOAD, insns + "GPL"  -------->  kern_sys_bpf()
>             <---- prog_fd ---------------
>   BPF_RAW_TRACEPOINT_OPEN prog_fd  ----->  kern_sys_bpf()
>             <---- link_fd ---------------
> 
>                     events: no messages, no exits
>                                           exec -> program runs,
>                                           record in the ring buffer
>   reads the producer position,
>   the record, and writes the
>   consumer position, all in
>   guest memory
> 
>   OP_CLOSE link_fd  -------------------->  close_fd(): detached
>             <---- 0 ---------------------
>   OP_CLOSE prog_fd  -------------------->  close_fd(): freed
>             <---- 0 ---------------------
> 
> Each request and reply is a le32 length and the struct, one at a time.
> The ring buffer's pages stay allocated, for later programs too, until
> the host closes map_fd.
> 
> Patch 1 adds map_get_pages, a map operation that gives the struct pages
> mmap() would map, in the same order; ring buffers implement it. Patch 2
> is the loader.
> 
> Tested on x86-64 under KVM with Hearth [1], a small Rust VMM whose
> vsock device is the host end:
> 
>  - tp_btf, fentry and fexit programs, several at once, sharing a ring
>    buffer;
>  - ring buffers of 64 KiB, 4 MiB and 64 MiB;
>  - loading, attaching, detaching and unloading programs while the
>    guest runs, from Hearth's QMP monitor; a reload is the new programs
>    loaded and attached, then the old ones unloaded, and a load the
>    verifier rejects leaves the running ones as they were;
>  - cost per event in the guest, against a 671 ns getppid(): an empty
>    fentry program adds 27 ns, fexit 45 ns, tp_btf/sys_enter 57 ns.
> 
> Prior work: Leonardi et al. [3] inject BPF programs from the host
> through a guest agent on virtio-serial, which forwards their events;
> virtio-trace [4] spliced ftrace pages to the host through a guest
> agent too; and Joel Fernandes suggested the VMM pass BPF programs to
> the guest for paravirtualised scheduling [5]. I found no loader in the
> guest kernel.
> 
> Why not an agent, then? It needs no kernel change, but needs a working
> guest userspace, starts only after init, can be killed, and copies
> every event out. Nor is the guest's userspace always the host's to
> change, as Joel Fernandes noted for Android guests [6]. Here the guest
> kernel cooperates once, by building the loader in.

Someone who can use this feature has a great deal of knowledge and
control over the guest. I think this should be done in guest userspace.
Production kernels probably won't build in this feature for security
reasons either way.

> Questions:
> 
>  1. vsock, or a dedicated virtio device? I wrote that first [2]; it
>     works the same, but needs a device ID and VMMs that implement it.

A protocol that runs over vsock makes sense to me since it is much
simpler than adding a new virtio device type and there is no need to
interface with a kernel driver subsystem here (e.g. net, audio, block,
etc).

>  2. The guest runs what whoever listens on the host's port 191 sends.
>     The loader is built in but off unless the command line enables it,
>     and its port, settable with bpf_loader.port, stays in the reserved
>     range, which with vhost-vsock only a privileged host process can
>     bind. Is that enough or should it refuse to run in confidential
>     guests (TDX, SEV-SNP)? I haven't explored this topic deeper.

Confidential guest memory is mostly encrypted, so the host won't be able
to communicate via memory unless additional steps are taken to make the
shared pages accessible to the host.

It wouldn't hurt to refuse to start the vsock listener in certain
situations (e.g. confidential guests, kernel lockdown?) just as an
additional layer of defense in case someone accidentially enables it
(this applies also if this feature is implemented as a guest userspace
process).

>  3. Is map_get_pages the right interface? I have gone through several
>     iterations here and I may be a bit out of my depth with all the
>     solutions, so I kept this one as a fair compromise. A scatterlist
>     sounds natural here, but would suit a dedicated virtio device
>     (question 1) better than vsock.
> 
> Limitations: built in only, as kern_sys_bpf() is in the BPF_INTERNAL
> namespace; fds inside a bpf() attr are not checked against those the
> loader created; one connection, with no reconnect, so programs do not
> survive live migration; the verifier log is not returned, as it is
> written with copy_to_user().
> 
> The code and changelogs were written with an AI coding assistant
> (Claude Opus 5.5, in Claude Code), from my design and directions; I
> have reviewed the code line-by-line and made several improvements from
> the original. I know vsock and virtio well, but had not worked with
> BPF's kernel internals before, so there I relied on the assistant more
> than I would like: map_get_pages, the use of kern_sys_bpf(), and the
> handling of the attr and the fds deserve a closer look from BPF
> reviewers. The idea for this came over a weekend when I was thinking
> of a solution to more easily trace Hearth guests (something I do often
> for my technical writing).
> 
> Above all, I would like to know whether there is interest in having
> something like this upstream, before I invest more time in it.
> 
> [1] https://github.com/StjepanPoljak/Hearth/tree/vsock-bpf
> [2] https://github.com/StjepanPoljak/linux-virtio-bpf/compare/v7.4-rc1...virtio-bpf-fentry
> [3] https://doi.org/10.3390/fi18100555
> [4] https://lore.kernel.org/all/20120724023657.6600.52706.stgit@ltc189.sdl.hitachi.co.jp/
> [5] https://lore.kernel.org/all/CAEXW_YR5weKdRD3DfJCUPr4eyXtj=HgTqw0=oV_0Kh2VDVhDdg@mail.gmail.com/
> [6] https://lore.kernel.org/all/6595bee6.e90a0220.57b35.76e9@mx.google.com/
> 
> Stjepan Poljak (2):
>   bpf: Add a map_get_pages map operation
>   vsock: Add an experimental BPF loader for the host
> 
>  .../admin-guide/kernel-parameters.txt         |  16 +
>  include/linux/bpf.h                           |  10 +
>  include/uapi/linux/vsock_bpf.h                |  78 +++++
>  kernel/bpf/ringbuf.c                          |  16 +
>  kernel/bpf/syscall.c                          |  12 +
>  net/vmw_vsock/Kconfig                         |  11 +
>  net/vmw_vsock/Makefile                        |   1 +
>  net/vmw_vsock/bpf_loader.c                    | 308 ++++++++++++++++++
>  8 files changed, 452 insertions(+)
>  create mode 100644 include/uapi/linux/vsock_bpf.h
>  create mode 100644 net/vmw_vsock/bpf_loader.c
> 
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> -- 
> 2.53.0
> 
> 

