Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656712;
	b=LaME3X/eBvafGdJi0zniiBzf0SJ/h7RIlsF47jmSJ7EZQxV/Fzlxrk93sWQ52Zi9H6Vm
	 N314dNQR5ATO3jOUDzj0tnnkBK0qb7WmFwbehpOFPFllhFYTawaFjXLzg8h9c7vpBC8R8
	 kVnqYGrWPdtzz2i3LNkFb2RU+Sa7Qf2dNc1nUR/69MFa2R1UcyqOp6TnvYbf2WRN/kWa/
	 eHQNnXSJyiRmFOfTigFrI8IKkjqUthxsREKlguppDpd/UMLgYL0XzsS5tYBBYs4kcP3FJ
	 hWsUt303w+QvKUdDGiJWoutXVlMMSw9qV4wQjV2BOqkevr3xZr9PATCmWeRnRZ5RUvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656712;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5PQEKHJqJPvZvJ4SLTjOmZKGkQnDIAh+eBwkcRSnSr8=;
	b=4JPVZ/Y38wNRf8w0/UaCKF4wA37uKNPcNHNvk7aydarVS1TC8YtwWiVe+GihJ3x5VtdH
	 zZYM+vCq1MdCY7Noizx8QFmeiVHng6nMk2ptA12ivA6ilOXW66HVkg6YCxyeBgnFKhIni
	 XwW/vaJURunGuYPnLNI1avMREgRY0OSMSsoAfn/yAvckZVGSPBKx/w5bbFh2YarTGpr2Y
	 RWcXzhvkSEgKqig5iVFvzfP2bX7/qyLYTAQPTiAAnN/RAETrrAyd3rpkadnQnUASTf92z
	 ggzJlVibwDE8OuCG1vvMYbmuQeTcbP6ibegHigrgH1b9e2KEI/1A1jY4LUDMw3ifocA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oqs6d6aD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE21606A32D
	for <virtualization@lists.linux.dev>; Sat, 19 Dec 2026 05:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oqs6d6aD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 691591F000D9;
	Sat, 19 Dec 2026 05:05:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656712;
	bh=5PQEKHJqJPvZvJ4SLTjOmZKGkQnDIAh+eBwkcRSnSr8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oqs6d6aDglA02IP8J6Vg/JaiTluM9FCjYcJQs8LuT5UuznkehAeXNhuBXYEwJzcNO
	 kcsxoN730G2VMtzAHCKIB3phd5O6CzyDxKlZHlo2NgA2z8k9qvrlyJYGLTPiB0qEH+
	 DvfYNvCQN7FnfjRz3VKcqYWl9jl2wom37G9HyCwpTYpPb4Bd9TxgXt9EyGqgztJIOW
	 UIM+g0udFX0TSzPJH7KdIXT4ayAKxtI9X3VNNL4tpqzymqcfld1hDzUH3x/Npb7gHC
	 fuOEQSuhIEkeHVNjeyHVPdm6JokJMOzfb5hhpn8FsEWlEmEBYdfrQb6TJqkpwb8GW0
	 20jfBjAzOEa/Q==
Message-ID: <sashiko-outbox-279028@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtiofs: wait for pending release requests on submount
 unmount
Reply-To: sashiko-reviews@lists.linux.dev
To: Samridh <samridh@modal.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-samridh-virtiofs-submount-release-v1-1-ae2e196b38a3@modal.com>
References: <20261218-samridh-virtiofs-submount-release-v1-1-ae2e196b38a3@modal.com>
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
Date: Sat, 19 Dec 2026 05:05:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fuse: false sharing and atomic contention on fuse_mount
  num_release
--

commit f78b7dc80c6123004b16faaf323831e4e3a668ec
Author: Samridh <samridh@modal.com>

virtiofs: wait for pending release requests on submount unmount

This commit adds a per-mount num_release counter to struct fuse_mount and
makes fuse_mount_remove() wait for it to reach zero before unmounting any
non-last mount on a shared connection.

> diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
> index f741c31ea56e5..0227184ddf6da 100644
> --- a/fs/fuse/fuse_i.h
> +++ b/fs/fuse/fuse_i.h
> @@ -850,6 +850,9 @@ struct fuse_mount {
>  	/* Entry on fc->mounts */
>  	struct list_head fc_entry;
>  	struct rcu_head rcu;
> +
> +	/* Number of release requests still holding an inode of this mount */
> +	atomic_t num_release;
>  };
> =20
>  /*

[Severity: Medium]
Does adding num_release here introduce false sharing with fm->fc and fm->sb?

Before this patch, struct fuse_mount is 48 bytes and stays read-only after
mount setup.  Appending num_release places it in the same 64-byte cacheline
as fm->fc and fm->sb, which are read on hot paths such as
fuse_dentry_revalidate() and fuse_cache_read_iter().

Since fuse_prepare_release() and fuse_release_end() update num_release and
call wake_up_var() on every close, concurrent closes will repeatedly
invalidate that cacheline across CPUs and contend on the single counter.

Mounts without fc->auto_submounts also pay this cost on every close, even
though fuse_mount_remove() never waits on num_release for them.

Gating the tracking on fc->auto_submounts and moving num_release to its own
cacheline (or using a percpu_ref) would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-samridh-vi=
rtiofs-submount-release-v1-1-ae2e196b38a3@modal.com?part=3D1
