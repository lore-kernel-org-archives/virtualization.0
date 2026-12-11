Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019338;
	b=mP7nRNbpELcJekh9IY5FLFM2i1ByXidbO1dUeuUDMXd4vudn4NLL73egtQ2udynyfOYP
	 Uthc/veWCVOiXC/OAOQ5hI8pK9H3FUdC9OGVTex9fynMMle+dpyHqf+vw2MRu38TqVzjL
	 zj5iCDkC1W0SBKh7G7X30/y4g1A8xswz+Si6C1VU9Cvou0260UjQH2UFN4fHB5UiNlDLu
	 5IQMBXbMcS5vjFNA3Cq59gpz8cS8dgUTFM2gt2yPUB4V8MZqtdXLRi29ZqxmL9XMnVn+M
	 r6xAUVm2EzBPvex4QJZgn0OLappK6UTCNsgqzeyfhKfsrWWhMepjO19K4oNqLtA1ajA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019338;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yERJHYtuzSwQLflgPHlXQ/OmEQYKmcm+ZgH/+wHQJoA=;
	b=bI1Wu0vvKhzussqvwahOkPu44cDrgwONPgOrGdxwQ1NNTVCvIKhasmRqW4TfEMxQ0G3K
	 kfnogdttN8RAwJOvq+6Mhfcs0XJICp1/FyV+cZGzIi5lcbtZNpDoRtq5qEfbcLwWEhM69
	 jMN1Rr0d3Nm1lTMaDE81urjvQMG3y404iZVrCE214+jRUAosA1+ppGZUJHYAVuIPZlVnl
	 LF+iobP5x/7qGOHXyOYhmkq356aM0CNC8zZhcmaviMEEFpMM9eH2mR/F92yBhYI4T8eYN
	 U6vD18/kL4+NIyqRlhzCzYhyK+oF2adCG49+n3DUyNm57GwJQQi6yOL/zexwp23J6tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NkTnK8L5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26050606A31D
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 20:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NkTnK8L5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFA4D1F01562;
	Fri, 11 Dec 2026 20:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019338;
	bh=yERJHYtuzSwQLflgPHlXQ/OmEQYKmcm+ZgH/+wHQJoA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NkTnK8L5imJNFjP+SjGdnAukcbcTQBkluKI9avbJJvhWz+jAGBVo39m7fkXaeD0x/
	 pVxrBAkBCRrDjZvS+it4xApcriRxt3wRTp+iWc3QjrzLhPZyCYAIe/MKaP4r+II0RQ
	 wuQZtDqAfx5bZiUz6venyQQmEm+njkMD3JJYFngtXOy95gkvTk1sVaZW/klGrd13Zc
	 U1Y2HGvBtbh1OtTNMZGM7LldrsdEIIGb/GQdC6LhdrvAHDmBUTBmgl3Cuvir7QW544
	 lT38PRoJr9lggqbfMF+A3ZIQafEmiEnaiaUHOYlP15fRKxGRSop7D/KDAnJPt+v8yq
	 Nlz/8dkv1E7Kw==
Message-ID: <sashiko-outbox-264490@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/3] virtiofs: expose an inode budget for the
 mounted connection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lachlan MacKenzie" <lachlanmackenzie1234@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211-inode-budget-send-v1-2-9558180a3c8e@gmail.com>
References: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
 <20261211-inode-budget-send-v1-2-9558180a3c8e@gmail.com>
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
Date: Fri, 11 Dec 2026 20:02:17 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] virtiofs: conn_mutex placement splits hot pointers and causes
  false sharing
- [Medium] virtiofs: small inode_budget 1..7 defeats backoff and
  triggers shrinker storm
- [Low] virtiofs: mix of scoped_guard() and goto unwind in
  virtio_fs_fill_super()
- [Low] virtiofs: virtio_fs_reconfigure() rejects fstab inode_budget on
  remount
--

commit 146f9c927412000891f272cbabe1292be3d060d0
Author: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>

virtiofs: expose an inode budget for the mounted connection

This commit adds the inode_budget=3D mount option, module parameter, and
sysfs attributes (inodes and inode_budget) for virtiofs connections,
publishing mounted_fc under a per-device conn_mutex and validating
explicit budgets on repeated mounts and reconfiguration.

> diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
> index d247a02cdca93..a7cd6afe86a6b 100644
> --- a/fs/fuse/virtio_fs.c
> +++ b/fs/fuse/virtio_fs.c
> @@ -72,6 +72,10 @@ struct virtio_fs {
>  	unsigned int num_request_queues; /* number of request queues */
>  	struct dax_device *dax_dev;
> =20
> +	/* Borrowed until the last mount releases the connection. */
> +	struct mutex conn_mutex;
> +	struct fuse_conn *mounted_fc;
> +
>  	unsigned int *mq_map; /* index =3D cpu id, value =3D request vq id */
> =20
>  	/* DAX memory window where file contents are mapped */

[Severity: Medium]
Does placing conn_mutex and mounted_fc between dax_dev and mq_map split
the hot read-only pointers across cachelines and introduce false sharing?

Previously vqs and mq_map sat in the same 64-byte cacheline, both read
on every virtio_fs_send_req(), with vqs also read in vq_to_fsvq() on
every virtqueue completion interrupt.  Inserting conn_mutex here pushes
mq_map onto the next cacheline and puts conn_mutex.owner on the same
cacheline as vqs, so reads of the world-readable inodes or inode_budget
sysfs files bounce that cacheline across CPUs handling I/O.

Moving conn_mutex and mounted_fc to the end of struct virtio_fs in their
own cacheline (with ____cacheline_aligned_in_smp) would keep vqs and
mq_map together and avoid the false sharing.

[ ... ]

> +static ssize_t inode_budget_store(struct kobject *kobj, struct kobj_attr=
ibute *attr,
> +				  const char *buf, size_t count)
> +{
> +	struct virtio_fs *fs =3D container_of(kobj, struct virtio_fs, kobj);
> +	struct fuse_conn *fc;
> +	u32 budget;
> +	int err =3D kstrtou32(buf, 0, &budget);
> +
> +	if (err)
> +		return err;
> +	guard(mutex)(&fs->conn_mutex);
> +	fc =3D fs->mounted_fc;
> +	if (!fc)
> +		return -ENODEV;
> +	fuse_set_inode_budget(fc, budget);
> +	return count;
> +}

[Severity: Medium]
Can setting inode_budget to a small non-zero value (1..7) cause a
shrinker storm?

All three inputs (inode_budget_store(), inode_budget=3D, and the module
parameter) pass any u32 to fuse_set_inode_budget().  For values 1..7,
budget / 8 truncates to 0 in fs/fuse/inode.c:

fs/fuse/inode.c:fuse_budget_count() {
	...
	floor =3D atomic_long_read(&fc->budget_floor);
	if (n > floor && n - floor > budget / 8)
		queue_work(system_dfl_wq, &fc->budget_work);
}

The same budget / 8 term in fuse_budget_remaining() eliminates the
hysteresis below the watermark.  Once more than budget inodes are in
use, every subsequent inode allocation exceeds budget_floor by 1 and
queues fuse_budget_work() to run full shrinker scans with no backoff.

Clamping the step to max(budget / 8, 1U) in fs/fuse/inode.c or rejecting
small non-zero budgets on input would avoid this.

[ ... ]

> @@ -1665,6 +1730,10 @@ static int virtio_fs_fill_super(struct super_block=
 *sb, struct fs_context *fsc)
>  	/* Previous unmount will stop all queues. Start these again */
>  	virtio_fs_start_all_queues(fs);
>  	fuse_send_init(fm);
> +	fuse_set_inode_budget(fc, ctx->inode_budget_present ? ctx->inode_budget=
 :
> +			      READ_ONCE(inode_budget));
> +	scoped_guard(mutex, &fs->conn_mutex)
> +		fs->mounted_fc =3D fc;
>  	mutex_unlock(&virtio_fs_mutex);
>  	return 0;

[Severity: Low]
This isn't a bug, but virtio_fs_fill_super() mixes scoped_guard() with
manual mutex_lock()/mutex_unlock() and goto-based error unwinding.
Using plain mutex_lock()/mutex_unlock() around fs->mounted_fc =3D fc (or
converting the whole function to scope-based cleanup) would keep the
cleanup style consistent.

[ ... ]

> @@ -1729,6 +1805,21 @@ static int virtio_fs_test_super(struct super_block=
 *sb,
>  	return fsc_fm->fc->chan->iq.priv =3D=3D sb_fm->fc->chan->iq.priv;
>  }
> =20
> +static int virtio_fs_validate_budget(struct fs_context *fsc, struct supe=
r_block *sb)
> +{
> +	struct fuse_fs_context *ctx =3D fsc->fs_private;
> +	struct fuse_conn *fc =3D get_fuse_conn_super(sb);
> +
> +	if (ctx->inode_budget_present && ctx->inode_budget !=3D READ_ONCE(fc->i=
node_budget))
> +		return invalf(fsc, "Use sysfs to change the mounted inode budget");
> +	return 0;
> +}
> +
> +static int virtio_fs_reconfigure(struct fs_context *fsc)
> +{
> +	return virtio_fs_validate_budget(fsc, fsc->root->d_sb);
> +}

[Severity: Low]
Will virtio_fs_reconfigure() break fstab-based remounts after the live
budget is changed through sysfs?

If /etc/fstab specifies inode_budget=3DN and the administrator later
changes /sys/fs/virtiofs/<n>/inode_budget (for example to 0, which
fuse_show_options() omits from /proc/mounts), a subsequent
"mount -o remount,ro /mnt" passing fstab options fails with -EINVAL.
Unlike fuse_parse_param(), virtio_fs_parse_param() does not ignore
options when fsc->purpose =3D=3D FS_CONTEXT_FOR_RECONFIGURE && fsc->oldapi.

Ignoring fsc->oldapi options during reconfigure (as fuse_parse_param()
does) or applying the new budget in virtio_fs_reconfigure() would avoid
rejecting unrelated remounts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-inode-budg=
et-send-v1-0-9558180a3c8e@gmail.com?part=3D2
