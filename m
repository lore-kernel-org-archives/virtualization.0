Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930018;
	b=b6hzU3UpLhzKWYlOGKY+Ty6TmKcmv8udU6L2PDeTO9/U2JAGKL3IPJkGbYDZMoWh3wtT
	 7aygOzu+33/4Js7cRH8flMYjuZnCI3XkfbzAU0jcS6DdfmCyDNNtmRwoNv3fvl+WWGUc2
	 +CbXed9s8JvYPRszesdo6fuhYN2OqXjuDBYoW7T6s0/6Cv4jKNUYFhMrTSsBQZSmJNwXt
	 4Uxw/OhLKoVdvXHsmVquZ1MmrsDeHHkNIBWE0HYb9rrUiFi4LMdMoc/KMGhzvoMMci0FO
	 hSF1RfLZGNl62+LzlM4/jiZ16x+dZbODNLE/YjDdfXki/yCvb+lRVPh0EY+wexzkW9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hv5nMosdFpkoxEX+vsMXJnxofDuIu1lzYfDjXkkviC0=;
	b=rz5jgs0JneytpZFLLSm4YC9kqAmqbTC6c/5E/uw9vWbFfS+JoJ06dHZylIyc4LO3hheo
	 kX7J756bTIanugjdlF17uy4yv181573IFnxssYmVl/kiUnsu3i7HBX/UrGI4jvCg5TuoV
	 /EV/ls/cgcGRAefNaon17ZDH0qJfdlyYFgnWsH43RDVK5oIe4V5EK01fzbwju+fR2iGqr
	 12qO27Q6pcVGDmogmWgcrQGsCYiOJAxXH6TWLA5nKG3cVsbCK63Zk7jwB6OCR4cpldUwt
	 VjjkpS0Im4XINi6i52u6IsE8pKmKIIvfpPhYuYo89GgDo6JxTglSj4wHly0AlWZ7KmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EphOsOkt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A18606A31A;
	Thu, 10 Dec 2026 19:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EphOsOkt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C1751F0092B;
	Thu, 10 Dec 2026 19:13:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930018;
	bh=hv5nMosdFpkoxEX+vsMXJnxofDuIu1lzYfDjXkkviC0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EphOsOkt2mYqpIJOtE5TCPbvfVn/bpxKMM7aTDpI99q9RIXV0dSNIm40UyjmG5UWn
	 YrYcvZLUkS4cAWw3O1q5xLf6p5GGGhQ/HzU7BSHCRKlyjqZwjBXF57HmX7NVm5SWnb
	 UV5z/jMW9xmAOsRo2qLgRKJ9n5Id+ZSru8W0Ksqur93hPG2+qS5kbhpBH1ug2eUsB6
	 sr1NdKeuPS8EypOvDXMAooReeYc+5itXWPD0CV9vKVw92deYY4bAg7s0tEJ7m4rhwV
	 vs53tZnPCkiqFVG4D8Y4V0tqn9dLh7wy6yGBSljnoO3RYifiB6qPBLmhiXxEOxZwXl
	 UiSW0pbO8rmug==
Message-ID: <sashiko-outbox-261898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] vsock: Add an experimental BPF loader for the
 host
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stjepan Poljak" <stjepan.poljak@gmail.com>
Cc: bpf@vger.kernel.org, virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261210185254.555018-3-stjepan.poljak@gmail.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com>
 <20261210185254.555018-3-stjepan.poljak@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:13:37 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] vsock: bpf_loader connects via loopback when no g2h transport
  is loaded
- [High] vsock: unvalidated pointers and lengths in vsock_bpf_run()
  kern_sys_bpf()
- [Medium] vsock: unversioned UAPI lacks guest ABI metadata and claims
  bpf_loader.*
- [Medium] vsock: missing virt barriers for ringbuf pages on
  CONFIG_SMP=3Dn guests
- [Medium] vsock: MSG_WAITALL in vsock_bpf_recv() fails with -ENOMEM on
  Hyper-V and VMCI
- [Medium] vsock: vsock_bpf_thread() leaks vsock_bpf_fds XArray and
  pollutes init_files
- [Medium] vsock: allocating fd 0 from init_files breaks BPF syscalls
  checking fd !=3D 0
- [Medium] vsock: vsock_bpf_own() leaks bpf_map ref and desyncs fds
  after bpf_sys_close()
- [Medium] vsock: deferred __fput() in vsock_bpf_close() delays BPF link
  detach past reply
- [Medium] vsock: BPF fds left in init_files are pinned across close by
  UMH dup_fd()
- [Medium] vsock: kern_sys_bpf() proxy breaks user-copy BPF paths and
  drops test.retval
- [Low] bpf: vsock_bpf_ringbuf() calls memcpy(NULL, ..., 0) in
  ringbuf_map_get_pages()
--

commit 05c104b95b6329f07eba8dd02e71583ee709cebd
Author: Stjepan Poljak <stjepan.poljak@gmail.com>

vsock: Add an experimental BPF loader for the host

This commit adds an opt-in boot-time kernel thread that connects to the host
over vsock and executes bpf() commands, returns ring buffer physical page
addresses, and closes tracked file descriptors on behalf of the host.

> diff --git a/include/uapi/linux/vsock_bpf.h b/include/uapi/linux/vsock_bp=
f.h
> new file mode 100644
> index 0000000000000..f0dd87ef824bc
> --- /dev/null
> +++ b/include/uapi/linux/vsock_bpf.h

[ ... ]

> +struct vsock_bpf_req {
> +	__le32 op;
> +	/* OP_BPF: the bpf() command. OP_RINGBUF, OP_CLOSE: the fd. */
> +	__le32 arg;
> +	/*
> +	 * OP_BPF: data has nr_bufs struct vsock_bpf_buf, then attr_size
> +	 * bytes of the union bpf_attr, then the buffers, in order. As with
> +	 * bpf(), the attr may be shorter than the guest's, and longer if
> +	 * the rest is zero.
> +	 */
> +	__le32 attr_size;
> +	__le32 nr_bufs;
> +	__u8 data[];
> +};

[Severity: Medium]
Should an explicitly experimental wire format without version, flags, or
reserved fields be exported as permanent UAPI in include/uapi/?  Once merge=
d,
struct vsock_bpf_req and struct vsock_bpf_reply cannot be extended without
breaking host clients.

In addition, VSOCK_BPF_OP_RINGBUF returns guest physical page addresses
without reporting guest PAGE_SIZE or sizeof(unsigned long), so a host with a
different page size or word width (such as a 4 KiB host reading a 16 KiB or
64 KiB arm64 guest) will miscalculate consumer_pos, producer_pos, and data
offsets in struct bpf_ringbuf.  VSOCK_BPF_OP_BPF also copies union bpf_attr
in guest-native endianness inside an otherwise little-endian framing without
documenting it.

Separately, building net/vmw_vsock/bpf_loader.o as its own built-in object
claims the generic top-level bpf_loader.enable=3D and bpf_loader.port=3D bo=
ot
parameters for a vsock-specific feature.

> diff --git a/net/vmw_vsock/Kconfig b/net/vmw_vsock/Kconfig
> index 8e803c4828c42..98d2192e90d5f 100644
> --- a/net/vmw_vsock/Kconfig
> +++ b/net/vmw_vsock/Kconfig
> @@ -26,6 +26,17 @@ config VSOCKETS_DIAG
> =20
>  	  Enable this module so userspace applications can query open sockets.
> =20
> +config VSOCK_BPF_LOADER
> +	bool "Let the host load BPF programs over vsock (EXPERIMENTAL)"
> +	depends on VSOCKETS=3Dy && BPF_SYSCALL

[Severity: Medium]
Can VSOCK_BPF_LOADER be enabled on a CONFIG_SMP=3Dn guest kernel?

vsock_bpf_ringbuf() hands raw guest physical page addresses to an external
host CPU, while kernel/bpf/ringbuf.c synchronizes producer_pos, consumer_po=
s,
and record headers with smp_store_release(), smp_load_acquire(), and xchg().
When CONFIG_SMP is disabled on weakly-ordered architectures (such as RISC-V,
32-bit ARM, or PowerPC), those compile to plain compiler barriers with no
hardware fence, so an SMP host can observe reordered writes and read corrupt
ring buffer records.

VSOCK_BPF_LOADER should depend on SMP unless ringbuf uses virt_* barriers
when exposed to the host.

> diff --git a/net/vmw_vsock/bpf_loader.c b/net/vmw_vsock/bpf_loader.c
> new file mode 100644
> index 0000000000000..3985b186b2071
> --- /dev/null
> +++ b/net/vmw_vsock/bpf_loader.c

[ ... ]

> +/* From kernel/bpf/syscall.c; see tools/lib/bpf/skel_internal.h. */
> +int kern_sys_bpf(int cmd, union bpf_attr *attr, unsigned int size);

[Severity: Medium]
Should net/vmw_vsock/bpf_loader.c hand-declare kern_sys_bpf() and expose it
as a generic bpf() proxy?  kern_sys_bpf() is exported in the BPF_INTERNAL
namespace for BPF light skeletons, and vsock_bpf_own() duplicates the
fd-returning command list from bpf_sys_bpf().

Because vsock_bpf_thread() runs as a kthread with kernel pointers patched
into attr, several commands that kern_sys_bpf() accepts still use __user
copy helpers and fail with -EFAULT: verifier and BTF log_buf in
bpf_log_attr_init(), named raw tracepoints in bpf_raw_tp_link_attach(), and
kprobe_multi/uprobe_multi/tracing_multi links in kernel/trace/bpf_trace.c.

In addition, for BPF_PROG_TEST_RUN under CONFIG_BPF_JIT, kern_sys_bpf()
writes the program's return value into attr->test.retval and returns 0, so
vsock_bpf_run() silently discards negative failures and reports 0 to the
host.

[ ... ]

> +static int vsock_bpf_recv(struct socket *sock, void *buf, size_t len)
> +{
> +	struct kvec iov =3D { buf, len };
> +	struct msghdr msg =3D {};
> +	int ret =3D kernel_recvmsg(sock, &msg, &iov, 1, len, MSG_WAITALL);
> +
> +	return ret =3D=3D len ? 0 : ret < 0 ? ret : -EPIPE;
> +}

[Severity: Medium]
Will MSG_WAITALL fail with -ENOMEM for valid requests on Hyper-V or VMCI?

__vsock_stream_recvmsg() rejects any MSG_WAITALL read whose length is at
least transport->stream_rcvhiwat(vsk) with -ENOMEM.  On Hyper-V,
hvs_stream_rcvhiwat() is HVS_MTU_SIZE + 1 (16385 bytes), and on VMCI it is
the negotiated consume_size, so any valid request between 16385 and
VSOCK_BPF_REQ_SIZE (65536) bytes causes vsock_bpf_serve() to drop the
connection.

Looping kernel_recvmsg() without MSG_WAITALL until len bytes arrive avoids
the transport watermark check.

[ ... ]

> +	memcpy(&attr, attr_in, min_t(u32, attr_size, sizeof(attr)));
> +
> +	for (i =3D 0; i < nr_bufs; i++) {
> +		u32 off =3D le32_to_cpu(bufs[i].attr_off);
> +		u32 buf_len =3D le32_to_cpu(bufs[i].len);
> +		u64 addr =3D (unsigned long)buf;
> +
> +		if (off % sizeof(addr) || (u64)off + sizeof(addr) > attr_size ||
> +		    buf_len > end - buf)
> +			return -EINVAL;
> +		if (off + sizeof(addr) > sizeof(attr))
> +			return -E2BIG;
> +		memcpy((u8 *)&attr + off, &addr, sizeof(addr));
> +		buf +=3D buf_len;
> +	}
> +	return kern_sys_bpf(le32_to_cpu(req->arg), &attr, sizeof(attr));

[Severity: High]
Can a malformed VSOCK_BPF_OP_BPF request dereference arbitrary kernel
pointers or read and write out of bounds past the req buffer?

vsock_bpf_run() copies raw wire bytes into attr, overwrites only offsets
listed in bufs[], discards buf_len, and passes &attr to kern_sys_bpf() with
uattr.is_kernel set.  Under CONFIG_BPF_JIT, BPF_PROG_TEST_RUN casts
attr->test.ctx_in directly to a kernel pointer and runs the program on up to
U16_MAX bytes without checking that ctx_in came from bufs[] or fits in
buf_len.

Similarly, bpf_check_uarg_tail_zero() calls memchr_inv() directly on kernel
pointers for func_info, line_info, core_relos, and iter_info without nofault
handling, so an unpatched pointer or a buf_len shorter than the attr size
field causes an out-of-bounds read or an immediate kernel oops.

[ ... ]

> +	if (fd < 0)
> +		return fd;

[Severity: Medium]
Can the first fd-creating BPF command return fd 0 and break later BPF calls?

vsock_bpf_thread() shares init_files, which starts completely empty, so the
first allocated fd is 0.  Multiple BPF paths treat fd 0 as unset or vmlinux:
bpf_prog_load() checks if (attr->attach_prog_fd) and falls back to vmlinux
BTF, bpf_tracing_prog_attach() returns -EINVAL when tgt_prog_fd is 0 with a
non-zero btf_id, and check_pseudo_btf_id() treats btf_fd 0 as btf_vmlinux.

Reserving fd 0 (or unsharing a private files_struct with fd 0 occupied)
avoids handing fd 0 to the host.

> +	err =3D xa_err(xa_store(&vsock_bpf_fds, fd, xa_mk_value(0), GFP_KERNEL)=
);

[Severity: Medium]
Does discarding the return value of xa_store() leak a struct bpf_map
reference if an fd is closed outside vsock_bpf_close()?

A BPF_PROG_TYPE_SYSCALL program run via BPF_PROG_TEST_RUN can call
bpf_sys_close() on a ring buffer map fd whose struct bpf_map pointer is
stored in vsock_bpf_fds.  When a later command reuses that fd slot,
xa_store() overwrites the old pointer without calling bpf_map_put(),
permanently leaking the map and its ring buffer pages.  If another kthread
reuses that slot in init_files first, a subsequent VSOCK_BPF_OP_CLOSE closes
the unrelated kthread's fd.

[ ... ]

> +	/* A map that gives its pages has a fixed number of them. */
> +	n =3D bpf_map_get_pages(map, NULL, 0);

[Severity: Low]
Does calling bpf_map_get_pages(map, NULL, 0) trigger undefined behavior in
ringbuf_map_get_pages()?

ringbuf_map_get_pages(), added in commit "bpf: Add a map_get_pages map
operation", passes pages straight to memcpy() with length 0 without checking
if (max), violating C's nonnull requirement for memcpy() and tripping
sanitizers on every VSOCK_BPF_OP_RINGBUF request.

[ ... ]

> +static long vsock_bpf_close(int fd)
> +{
> +	void *entry =3D xa_erase(&vsock_bpf_fds, fd);
> +
> +	if (!entry)
> +		return -EBADF;
> +	if (!xa_is_value(entry))
> +		bpf_map_put(entry);
> +	return close_fd(fd);
> +}

[Severity: Medium]
Does close_fd() actually detach a BPF link before vsock_bpf_serve() replies
0 to the host?

Because vsock_bpf_thread() runs with PF_KTHREAD set, close_fd() ->
__fput_deferred() bypasses task_work and queues the file onto
delayed_fput_work with a 1-jiffy delay.  bpf_link_release() therefore has
not run when VSOCK_BPF_OP_CLOSE returns 0, leaving the link attached and
writing to ring buffers (or blocking an immediate re-attach with -EBUSY)
past the reply.

Flushing delayed fput before returning ensures teardown finishes before the
host sees the reply.

[ ... ]

> +	struct sockaddr_vm addr =3D {
> +		.svm_family =3D AF_VSOCK,
> +		.svm_cid =3D VMADDR_CID_HOST,
> +		.svm_port =3D vsock_bpf_port,
> +	};
> +	struct vsock_bpf_req *req;
> +	struct socket *sock;
> +	int i, err =3D 0;
> +
> +	/* Nothing does DMA from it: it may be anywhere. */
> +	req =3D kvmalloc(VSOCK_BPF_REQ_SIZE, GFP_KERNEL);
> +	if (!req)
> +		goto out;
> +
> +	for (i =3D 0; i < CONNECT_TRIES; i++) {
> +		err =3D sock_create_kern(&init_net, AF_VSOCK, SOCK_STREAM, 0, &sock);
> +		if (err)
> +			goto out;
> +		err =3D kernel_connect(sock, (struct sockaddr_unsized *)&addr,
> +				     sizeof(addr), 0);
> +		if (!err)
> +			break;
> +		sock_release(sock);
> +		msleep(CONNECT_DELAY_MS);
> +	}

[Severity: High]
Can a local guest process intercept this connection over vsock_loopback when
no guest-to-host transport is loaded?

When transport_g2h is NULL (for example when virtio-vsock is built as a
module or absent) and CONFIG_VSOCKETS_LOOPBACK is enabled (which defaults to
y), vsock_assign_transport() -> vsock_use_local_transport(VMADDR_CID_HOST)
routes the connection to transport_local.  Because __vsock_bind_connectible=
()
only requires CAP_NET_BIND_SERVICE for reserved ports, a local process
without CAP_BPF or CAP_SYS_ADMIN can accept the connection and execute
arbitrary BPF commands under init_cred.

Separately, if a modular guest-to-host transport loads after the 5-second
retry loop finishes, vsock_bpf_thread() exits permanently and never
connects.

[ ... ]

> +	vsock_bpf_serve(sock, req);
> +	sock_release(sock);
> +out:
> +	kvfree(req);
> +	return 0;

[Severity: Medium]
Does vsock_bpf_thread() leak vsock_bpf_fds and extra struct bpf_map
references when the session ends?

Once vsock_bpf_serve() returns, nothing ever accesses vsock_bpf_fds again,
yet the thread exits without releasing the map references stored in it or
calling xa_destroy(&vsock_bpf_fds).  Any raw BPF fds left open in
init_files also stay open for the lifetime of the kernel, cannot be closed
after a mid-session disconnect, and are duplicated by dup_fd() and closed in
begin_new_exec() on every subsequent call_usermodehelper() invocation.

[ ... ]

> +	return PTR_ERR_OR_ZERO(kthread_run(vsock_bpf_thread, NULL, "vsock-bpf")=
);

[Severity: Medium]
Can concurrent call_usermodehelper() invocations pin BPF links and maps open
in init_files across VSOCK_BPF_OP_CLOSE?

kthread_run() creates vsock_bpf_thread() with CLONE_FILES, so all BPF fds
live in init_files alongside unbound kworkers.  Whenever a kworker spawns a
usermode helper via user_mode_thread() without CLONE_FILES, copy_files() ->
dup_fd() takes an extra reference on every open fd in init_files:

CPU0 (UMH kworker)                CPU1 (vsock-bpf)
call_usermodehelper_exec_work()
  user_mode_thread()
    copy_files() -> dup_fd()
      get_file(bpf_link_file)
  ... blocks before execve() ...
                                  vsock_bpf_close(fd)
                                    close_fd(fd)  <-- refcount drops 2 -> 1
                                  replies 0 to host  <-- link still active

Until the unrelated usermode helper reaches do_close_on_exec() or exits,
bpf_link_release() does not run and the link stays attached even though
VSOCK_BPF_OP_CLOSE returned 0.  Unsharing a private files_struct for
vsock_bpf_thread() avoids exposing its fds to init_files.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210185254.5550=
18-1-stjepan.poljak@gmail.com?part=3D2
