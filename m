Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798328374;
	b=sq5d1BmTykWBE426J8JRuoo10Aj3jSP4fJzaIc6gwT6AhHZokpuYBtDx6RQjAR/HX2RN
	 +e2Mm2db+u2Evssk9vRu5oZmZjfqmIxBzIufpLvvxSwgC1ZGghMzY8/GdywZ5jHvF2EQC
	 tbmyczo8HWF6edJOAucFPxA24OwfB3hSCqE1dRYCWSzMCKgQJJ5Zw7mVQjQZP1pYRMZuU
	 Y/H0Cd8ouAlMk3iOla2/QK0SeIXHK04QKX453ULJT58FSZoTFmHLb8MzcZTxF419g0kVl
	 +qAq7hp8pb61p1OcEakaVSur+BTgbCHrHNuvy9cF4wwm46dfdIhN8hOC4LU4Y5TT1cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798328374;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Oeu1zkMr9GucNRX8gW2G6ySyRQdly456eYQYqluyTgY=;
	b=Pql2K+H4+Bj1iyoW6DnBNp6gdQOGJwK/Z4t0wDu5wYXT8BWSN1CokknZJao+3njv+o3Q
	 DWKh7SeNNwVA2Yd4Z4TeZUB4t3prlVHlFzUqyayDN8nlFUyPopkfRdayiBWD9ifx1Sg+a
	 lncFHvVmYjs5rtOISZfmJqB1XWmiiA+noFVNUa0EUSi17u2zC/UAVjkp0LeXZMYJ1gN7E
	 KeT8HQClAGKfv9TzrkZsXgeHHVR6w8ggmJmwz++ahuyJ6u2TIG3RvITQ+SshCn9smU5br
	 WCMOnZw+xoznzo0cuelOk5K3jNrWLkXYxy1mJv7/j4mNPgbvFmavqyHLgFodnAeZjvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMytMVto;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511EC606A31A;
	Sat, 26 Dec 2026 23:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMytMVto
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0C9F1F000DA;
	Sat, 26 Dec 2026 23:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798328374;
	bh=Oeu1zkMr9GucNRX8gW2G6ySyRQdly456eYQYqluyTgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dMytMVtouxrAf4Chxpb7P1j76QbMI9OWOEK2rGt488RkdswLbJsUgt1t4fSCG5MAk
	 8AB7YElyty0WQdhXmU3/frnZe5UnjLsOvDpa0HKjJja3YxDaUFIxeA4xX+8/PoJnVF
	 NR7yRZ5G4QS4lyME4zBVwQ4nfleAACtRhnySSoRiVKDAhTkdRC12ZmZoiYoaKZfcE5
	 fzeLhiayv09t7UIYoZlh3XEZdePNWsGSbrQ+JLJN9/0ON8RaBjHBMBTDyeXyA1FI8C
	 yWu7UYooU/ed+omD0vr7cpi1tVmFt8nfbfJMWKJDzDd2V0jwC7/z6xpoBYrxaodGri
	 k3e9gF8Jighpg==
Message-ID: <sashiko-outbox-289295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] tools/virtio: test dirty logging across vhost
 IOTLB mappings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261225233924.76890-2-bugs@stellman-greene.com>
References: <20261225233924.76890-1-bugs@stellman-greene.com>
 <20261225233924.76890-2-bugs@stellman-greene.com>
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
Date: Sat, 26 Dec 2026 23:39:33 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] tools/virtio: unnecessary 4 KiB page size check fails on
  16K/64K kernels
- [Medium] tools/virtio: bitmap memset races with TX worker in
  test_used_log()
- [Medium] tools/virtio: missing little-endian vring conversion in
  test_used_log()
- [Low] tools/virtio: vnet header size mismatch (10 vs 12) in
  test_used_log()
--

commit 507f3621a6fdc2bb92b8c7dcaf7961dcf34c8357
Author: Andrew Stellman <astellman@stellman-greene.com>

tools/virtio: test dirty logging across vhost IOTLB mappings

This commit adds vhost_iotlb_log_test, a vhost-net userspace test that
verifies used-ring dirty logging when a used element spans two device
IOTLB mappings, along with a companion rst document and Makefile and
.gitignore updates.

> diff --git a/tools/virtio/vhost_iotlb_log_test.c b/tools/virtio/vhost_iot=
lb_log_test.c
> new file mode 100644
> index 0000000000000..6dcf00a762c30
> --- /dev/null
> +++ b/tools/virtio/vhost_iotlb_log_test.c
> @@ -0,0 +1,171 @@

[ ... ]

> +	uint64_t features =3D (1ULL << VHOST_F_LOG_ALL) |
> +		(1ULL << VIRTIO_F_VERSION_1) |
> +		(1ULL << VIRTIO_F_ACCESS_PLATFORM);
> +	uint64_t log_base =3D (uintptr_t)bitmap, kick_value =3D 1;
> +	char *payload =3D (char *)ring + 1024;
> +	int fd, tap, kick, call, header_len =3D 10, rc;
> +
> +	/* The used element starts on page 3 and ends on page 5. */
> +	if (split)
> +		memset(second, 0xff, 4);
> +	desc =3D (void *)ring;
> +	avail =3D (void *)(ring + 256);
> +	memset(payload, 0, 70);
> +	memset(payload + 10, 0xff, 6);
> +	memset(payload + 16, 0x02, 6);
> +	payload[22] =3D (char)0x88;
> +	payload[23] =3D (char)0xb5;

[Severity: Low]
Should header_len be 12 instead of 10, with the Ethernet header starting
at payload + 12?

Because VIRTIO_F_VERSION_1 is negotiated without VHOST_NET_F_VIRTIO_NET_HDR,
vhost_net_set_features() sets sock_hlen to sizeof(struct virtio_net_hdr_mrg=
_rxbuf)
(12 bytes), while TUNSETVNETHDRSZ is set to 10.  On the TX batching path,
vhost_net_build_xdp() consumes 12 bytes as the vnet header and strips the
first two bytes of the destination MAC, shifting the Ethernet frame
delivered to the TAP device by 2 bytes.

> +	desc[0].addr =3D RING_IOVA + 1024;
> +	desc[0].len =3D 70;
> +	avail->ring[0] =3D 0;
> +	avail->idx =3D 1;

[Severity: Medium]
Should the vring fields be converted to little-endian with htole*() and
le16toh()?

With VIRTIO_F_VERSION_1 negotiated, vhost_init_is_le() unconditionally
forces little-endian vring accessors regardless of host endianness.  On
big-endian hosts, host-endian avail->idx =3D 1 is decoded by
vhost_get_avail_idx() as 256 (> vq->num), failing with -EINVAL, while
desc[0].addr, desc[0].len, and the later *(uint16_t *) read of used->idx
are also byte-swapped.

[ ... ]

> +	CHECK(!ioctl(fd, VHOST_NET_SET_BACKEND, &file));
> +	memset(bitmap, 0, PAGE_BYTES);
> +	CHECK(write(kick, &kick_value, sizeof(kick_value)) =3D=3D sizeof(kick_v=
alue));

[Severity: Medium]
Can memset(bitmap, 0, PAGE_BYTES) race with the vhost-net TX worker and
wipe out the dirty bits?

Because avail->idx =3D 1 and the IOTLB mappings are already installed before
VHOST_NET_SET_BACKEND, vhost_net_set_backend() -> vhost_net_enable_vq() ->
vhost_poll_start() polls the writable TAP device, gets EPOLLOUT, and
immediately queues handle_tx_net() on the vhost worker thread:

test_used_log()                   vhost worker
VHOST_NET_SET_BACKEND
  vhost_net_enable_vq()
    vhost_poll_start()
      tun_chr_poll() -> EPOLLOUT
      vhost_poll_queue()
                                  handle_tx_net()
                                    vhost_get_vq_desc() (avail->idx =3D=3D =
1)
                                    log_used() -> sets bits 3 and 5
                                    vhost_signal() -> signals call
memset(bitmap, 0, PAGE_BYTES)     <-- clears bits 3 and 5
write(kick, ...)
poll(call) -> POLLIN
CHECK(dirty(bitmap, 3))           <-- fails

After memset() zeroes bitmap, the subsequent kick finds no new descriptors
while call is already readable and used->idx is already 1, so the dirty-bit
checks fail spuriously.  Zeroing bitmap before VHOST_NET_SET_BACKEND (or
setting avail->idx =3D 1 only after memset()) avoids the race.

[ ... ]

> +int main(void)
> +{
> +	CHECK(sysconf(_SC_PAGESIZE) =3D=3D PAGE_BYTES);

[Severity: Medium]
Does this check needlessly fail the test on 16 KiB and 64 KiB page-size
kernels?

Nothing in vhost_iotlb_log_test requires host PAGE_SIZE to equal
VHOST_PAGE_SIZE (4096): mmap() and munmap() round lengths up to host
PAGE_SIZE and return 4 KiB-aligned mappings, and kernel dirty logging in
log_write() and set_bit_to_user() always uses fixed 4 KiB VHOST_PAGE_SIZE
granularity regardless of host PAGE_SIZE.  Removing the equality check or
checking sysconf(_SC_PAGESIZE) % PAGE_BYTES =3D=3D 0 allows the test to run
on non-4 KiB kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225233924.7689=
0-1-bugs@stellman-greene.com?part=3D2
