Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907630;
	b=Yl5y9L02rvsE4vmRjL2c3ZfgB8LVFnvPUV3hQMvbs6oHmcSSOpbU5TkBEhtSD380red6
	 QFDcMc/mUIOGjytsHnB4fD98N1EwCfh4dc3eGCq9O1eZXOOnHknLKjjnCLGD7qNnu9uIJ
	 PYgvXJQm9xlxaYY+mOJKEtwtstSfTqerHH7CMOz1DCKbyifGCpV69C2jxggB+voM9BpG+
	 AiJhdXI14chXbCKAJZirVMSvjINkci2TXJf9RRWhGjiOGALFIz5bcQuRcA29hPva5gLxd
	 QXAd8br/T9EutL0BPFbkJ+rBH4fB6m1/TsqCXF8gP2TIj1dgG6lqKt78Fl2SMBcRSWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N090s9JmfzwGNe78efVUMyJ9x3Xk+Y+2EHaY6TPoDf8=;
	b=s/GcZFFb3dAgFfV3T/JQV4dwcQos1fqat3+jX8id3kn8NUZtROjwXBkkM1Adse4LfYsl
	 KnQGD24lM5KW22nMP3IljZ07NSLMaSY1wxjTIktasSwyVuFd/f5/1N881Km0j6BzbHKlK
	 4mDYwyr4pesToiZut15xJCW7/AcXX4FY5UrW2btXCums1roUa7i8qnnRjZvKPLl1c/rI5
	 gmgNfNZ88QroyaWTaRArcwSrmePZi+8vHxHJdZY6SmRCJHaYO8GlQGEiX6spp0/5xqZkh
	 X9rybr67ypEudLaWAiwfFJicni36wCPtdWwMvAGlFrav9gdLiO25mlRoEKudUJccf1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrtgPIIM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FB5606A31A
	for <virtualization@lists.linux.dev>; Tue, 22 Dec 2026 02:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrtgPIIM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4D941F000D9;
	Tue, 22 Dec 2026 02:47:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797907630;
	bh=N090s9JmfzwGNe78efVUMyJ9x3Xk+Y+2EHaY6TPoDf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JrtgPIIMnLSPhbd/RYS2lQZvrvTj/01kYnzD7Lwxtbh3MecumtJ9oKFsdZ+144RrW
	 WHC60OHk0wqrVOQ2Z2hGpawKZMsZ4p8aGcz2dCgCrF0DZG9f67zpSxG4wI9or8BIOa
	 c9uq/lPQ+up2qQJLodoRayzwBAG2wVSDk/Fg+F/jrkrU9+THDcCqEZ54g/RgmKpUio
	 moVAwSzo3DhAJYKPRYMCjrcLnNl4aaFIZ8bKyyYZTqVn3kGoFnOvL1p8MtubYwCJHd
	 rNsqtLoCRPIySkZ+nvn6q2jbmVa9tsgtrVSl/T00zK75sMSwP0XlupzJyzny9x6wWa
	 qyRWtLtvb9YIw==
Message-ID: <sashiko-outbox-283642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] virtiofs: wait for pending release requests on
 submount unmount
Reply-To: sashiko-reviews@lists.linux.dev
To: Samridh <samridh@modal.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261221-samridh-virtiofs-submount-release-v2-1-9066c8b75b0f@modal.com>
References: <20261221-samridh-virtiofs-submount-release-v2-1-9066c8b75b0f@modal.com>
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
Date: Tue, 22 Dec 2026 02:47:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] virtiofs: false sharing and atomic contention on fuse_mount
  num_release
--

commit 48f5a153184775bb14e293793088dd8e18c2fe21
Author: Samridh <samridh@modal.com>

virtiofs: wait for pending release requests on submount unmount

This commit adds a per-mount atomic counter of release requests holding an
inode on auto_submounts connections and makes non-last unmount paths wait
for it to reach zero.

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

[Severity: Medium]
Can placing num_release in struct fuse_mount cause false sharing with the
read-mostly fm->fc and fm->sb pointers?

num_release shares a 64-byte cacheline with fm->fc and fm->sb.  Because
virtio_fs_get_tree() always sets fc->auto_submounts, every close on any
virtiofs mount (including synchronous closes with ff->count =3D=3D 1) updat=
es
num_release in fuse_prepare_release() and fuse_release_end().

On multi-vCPU guests, concurrent closes contend on this mount-wide atomic
and invalidate fm->fc for hot read-mostly paths such as LOOKUP_RCU walks in
fuse_dentry_revalidate() and cached reads in fuse_cache_read_iter().

fuse_release_end() also calls wake_up_var(&fm->num_release) on every 1-to-0
transition, probing the shared bit_wait_table even outside unmount.
Isolating num_release on its own cacheline (or only counting releases
deferred past close) and gating wake_up_var() on teardown would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-samridh-vi=
rtiofs-submount-release-v2-1-9066c8b75b0f@modal.com?part=3D1
