Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525480;
	b=o2jfgsyajULMS12OoxzS9Yt50Tt0xfmrQD4EJ7D2sP7MnGvJDPG92qdae1cUevLeAgrj
	 NLUYOzieoKXlNgzu9Mr3DKvTkrd468LIhPNWvbsTfSSQFRltFKEofR4S9Yq5dVQgkxHtV
	 xBYlNiEYVtuaZ3z11zD4rEcNs5hy4IJPm+SBuM8Wg2LkvS1M5fWvrIhDMAG8MlNseBZu0
	 ycSiD36A/GtZmJSthg81MxC1OKYn2fvuRaP0fBPT06Kt5q6C1KLW72XfLsVYlYy+p8LhW
	 SX0kRPVtFxoDe43LalzHPsjKh/v6Jp+fw3vGM0W766Qfsqqb1y3zwV16SSdu18JW3Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PfD5wI/SZY6hiXkOdNg/Pq12ny31aLTKTdFrXAQZTlM=;
	b=nTXpYve6skIEXsXWLF1LtdOHy3lLp1iSq+vXlC0cEY+xBcJBhzcOqtfed7lBWDe4QYQ4
	 eG4b8yGZPJreZnw+vwklDygo98dwcSvuRXT80UXKQwdp7F4mbdwiXH76Dxyszugk2qhhg
	 Kld2UzCYSBzNEYAjazpRTNbGjPaYaTFposzJhCW/iguJsUG6QGRvL+ngczEG5xd2e9BLd
	 jsTgnCrr2MyBt8cLlMmO+sWtWUArbDtNGZGkE4hE45xzVJWpLe0969WxYduBBkuoc2Y+0
	 Dr06waBxOSe7F+3jZpQd6GCVmhHxgfOfahuCGP0WSkPsyu9yTfO9FvAmhIXpOzi2f2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k830f/rg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5D6606A323
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k830f/rg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95A791F000DA;
	Thu, 17 Dec 2026 16:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525479;
	bh=PfD5wI/SZY6hiXkOdNg/Pq12ny31aLTKTdFrXAQZTlM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k830f/rg7l3XiJi2jBHk8HR2EzhWa/jPJD/QkTyggVTLGzLHxlsAM9DvFIVjI4QW0
	 K7B1kEt3joP/Y40x0Pk6gRHRsuD3wNosyiKX4gKxt1tzM+JXq3jad152kD9di4cOqD
	 pz6dtvKdkbMYHcQ8Uj3Ao7drfjCTJq2W4ERt+NgMq2+acUhTBjhguraU6xlQzNMN0F
	 4WW6WFWa3l0WmkEp3e4e1ug9d69V9FP4OLpL5RrPWbIEMAg1pcUG2D6XiKykam36Rw
	 huONFOpeEDVxkvawf+s1X2lUFha/Bs5BTQHoyue1/E+kOKT+XxyfTX8wqGRnxrirY2
	 4IJYATca2rt1g==
Message-ID: <sashiko-outbox-275671@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] tools/virtio: add a VDUSE virtio-net control
 virtqueue test
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>
In-Reply-To: <20261217162201.2446502-2-eperezma@redhat.com>
References: <20261217162201.2446502-1-eperezma@redhat.com>
 <20261217162201.2446502-2-eperezma@redhat.com>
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
Date: Thu, 17 Dec 2026 16:37:59 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] tools/virtio: vduse_net_test uses undeclared
  VDUSE_F_NET_CTRL_VQ
- [Medium] tools/virtio: flex-array struct before member in
  set_net_status()
- [Medium] tools/virtio: -Werror=3Dsign-compare build error in
  handle_request()
- [Low] tools/virtio: silent errors in setup_vq() and process_cvq()
  deadlock detach()
- [Low] tools/virtio: bail() and detach() leak persistent kernel
  VDUSE/vDPA devices
--

commit f4214244e3c947401c6431143cec5bfee1283452
Author: Eugenio P=C3=A9rez <eperezma@redhat.com>

tools/virtio: add a VDUSE virtio-net control virtqueue test

This commit adds vduse_net_test, a userspace test that creates a VDUSE
virtio-net device, binds it to virtio-net via virtio-vdpa, and exercises
the control virtqueue allowlist, link announcements, and device removal.

> diff --git a/tools/virtio/vduse_net_test.c b/tools/virtio/vduse_net_test.c
> new file mode 100644
> index 0000000000000..a04222d80cba9
> --- /dev/null
> +++ b/tools/virtio/vduse_net_test.c
> @@ -0,0 +1,657 @@

[ ... ]

> +static void set_net_status(uint16_t status)
> +{
> +	struct {
> +		struct vduse_config_data hdr;
> +		__le16 status;
> +	} data =3D {
> +		.hdr.offset =3D offsetof(struct virtio_net_config, status),
> +		.hdr.length =3D sizeof(data.status),
> +		.status =3D htole16(status),
> +	};

[Severity: Medium]
Does embedding struct vduse_config_data before status break compilation
with Clang?

struct vduse_config_data ends with a flexible array member (__u8 buffer[]),
and tools/virtio/Makefile builds vduse_net_test with -Werror without
disabling -Wgnu-variable-sized-type-not-at-end.  Using a union or a byte
buffer sized for both avoids the build failure.

[ ... ]

> +	vq->desc =3D iova_to_va(info.desc_addr, info.num * sizeof(*vq->desc));
> +	vq->avail =3D iova_to_va(info.driver_addr,
> +			       sizeof(*vq->avail) + info.num * sizeof(uint16_t));
> +	vq->used =3D iova_to_va(info.device_addr, sizeof(*vq->used) +
> +			      info.num * sizeof(struct vring_used_elem));
> +	vq->ready =3D vq->desc && vq->avail && vq->used;
> +
> +	/* VDUSE drops the kick eventfd when the device is reset. */
> +	if (ioctl(dev_fd, VDUSE_VQ_SETUP_KICKFD, &ev))
> +		bail("VDUSE_VQ_SETUP_KICKFD");
> +}

[ ... ]

> +static void process_cvq(void)
> +{
> +	struct vq *vq =3D &vqs[CVQ];
> +
> +	if (!vq->ready)
> +		return;
> +	while (vq->last_avail !=3D le16toh(vq->avail->idx)) {
> +		struct virtio_net_ctrl_hdr *hdr =3D NULL;
> +		virtio_net_ctrl_ack *ack =3D NULL;
> +		uint16_t head, i;
> +
> +		__atomic_thread_fence(__ATOMIC_ACQUIRE);
> +		head =3D le16toh(vq->avail->ring[vq->last_avail % vq->num]);
> +		for (i =3D head;; i =3D le16toh(vq->desc[i].next)) {
> +			struct vring_desc *d =3D &vq->desc[i];
> +			void *buf =3D iova_to_va(le64toh(d->addr), le32toh(d->len));
> +
> +			if (!buf)
> +				return;

[Severity: Low]
Can silently ignoring iova_to_va() failures in setup_vq() and process_cvq()
deadlock detach()?

If VDUSE_IOTLB_GET_FD fails during virtqueue setup or control virtqueue
processing, the device still replies VDUSE_REQ_RESULT_OK to
VDUSE_SET_STATUS and drops the control command without completing it.
virtnet_send_command_reply() then spins indefinitely waiting for the
descriptor, and when test_announce() times out and calls detach(),
VDPA_CMD_DEV_DEL blocks permanently in virtnet_remove() on
flush_work(&vi->config_work) while holding vdpa_dev_lock.

[ ... ]

> +static void handle_request(void)
> +{
> +	struct vduse_dev_response resp =3D { 0 };
> +	struct vduse_dev_request req;
> +	int i;
> +
> +	if (read(dev_fd, &req, sizeof(req)) !=3D sizeof(req))
> +		bail("read of a VDUSE request");

[ ... ]

> +	if (write(dev_fd, &resp, sizeof(resp)) !=3D sizeof(resp))
> +		bail("write of a VDUSE response");
> +}

[Severity: Medium]
Do these read() and write() comparisons fail to compile with
-Werror=3Dsign-compare?

tools/virtio/Makefile compiles vduse_net_test with -Wextra -Werror, which
rejects comparing signed ssize_t return values against unsigned size_t
sizeof(...) expressions on both GCC and Clang.  Casting sizeof(...) to
ssize_t fixes both checks.

[ ... ]

> +static void attach(void)
> +{
> +	int ret;
> +
> +	device_start(BASE_FEATURES);
> +	ret =3D vdpa_cmd(VDPA_CMD_DEV_NEW);
> +	if (ret) {
> +		errno =3D -ret;
> +		bail("VDPA_CMD_DEV_NEW");
> +	}
> +	bind_virtio_vdpa();
> +	find_netdev();
> +	ret =3D set_link(true);
> +	if (ret) {
> +		errno =3D -ret;
> +		bail("SIOCSIFFLAGS");
> +	}
> +}
> +
> +static void detach(void)
> +{
> +	vdpa_cmd(VDPA_CMD_DEV_DEL);
> +	device_stop();
> +}

[Severity: Low]
Can bail() in attach() or a failed VDPA_CMD_DEV_DEL in detach() leak
persistent kernel VDUSE and vDPA devices?

Closing dev_fd on exit only disconnects the backend in vduse_dev_release()
and leaves the kernel device allocated, so bailing after device_start() or
VDPA_CMD_DEV_NEW (for instance if virtio_vdpa is unavailable) leaves both
devices registered.  Similarly, if VDPA_CMD_DEV_DEL fails in detach() or
test_remove(), device_stop() still calls vduse_destroy(), which silently
fails with -EBUSY while dev->vdev is attached and causes subsequent tests
to fail with -EEXIST.

[ ... ]

> +	features =3D BIT_ULL(VDUSE_F_NET_CTRL_VQ);
> +	if (ioctl(ctrl_fd, VDUSE_SET_FEATURES, &features))
> +		bail("VDUSE_SET_FEATURES");

[Severity: Medium]
Is VDUSE_F_NET_CTRL_VQ defined in include/uapi/linux/vduse.h?

Only VDUSE_F_QUEUE_READY and VDUSE_F_SUSPEND are currently defined in
vduse.h, and vduse_dev.c:features_is_valid() still rejects
VIRTIO_NET_F_CTRL_VQ for VIRTIO_ID_NET.  Because tools/virtio/Makefile
adds vduse_net_test to the default test target, this breaks make -C
tools/virtio until the prerequisite UAPI and kernel VDUSE patches precede
this commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217162201.2446=
502-1-eperezma@redhat.com?part=3D1
