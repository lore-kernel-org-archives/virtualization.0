Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244105;
	b=h75pVRuGUG1RAY3weuHfYiB+9Q/bXmAbzcSScI4ruG7RHQ6CstOkM5jy2KzEGCIjp7pH
	 RlHiky5sL/KwYMHJjh9zgoQuXxFhpAsLw9IXGBH50H9uHc8SZgtisMqVDFJBhoohjxJOl
	 ejJXoOE7SIWJpQmcfjgIUh7Lwz4tVP7DaLwZA0HaCT8hMeOjOz0kU+DVd2fI26HpgwNnl
	 /ICQ/Mk9+85qdM7bYyLQ3dunuC+R+a2am6WRgrYeUY08YlFScSLsJ+00sHszjM2rTs6vZ
	 pRt7jDt5nIJTUdcbXK+tmnVdOIrdI8pYAzmI4F+Pkg7hzBfd/vFIbg9kw1U6SvTEIdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244105;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nZZcLzOSFT9jqUA1VtFu6sjSWAlCH7o9te8Ru0uTvRc=;
	b=RsQlWyVAjGLFBix1fCEUNPAXwWBzNrCqVXE28GgPcfOAKZ9K8CX068UYnk9zEf3UhhDN
	 OHieoUN99UErotMx4oIzs8zGDq5Bo62X1XC6Yxql1dP5sf0CoAj03PZfnJ9/IJCgQSK5s
	 CiHVgDK4P2ep1jm72SYOhDWxwQEUAPLghaCMJc1Yro/0qO4rZvEDp3AvuizBZxISrUP8x
	 svwzKiC2DBmsDih4qcaunP63+wDcYXGZS0b35HBUDwIhizAm85WhjPDL6WyFz/kdJ/zHg
	 1SxrndM4aHZaIOPUy7dbrufocAF/kd+5rt+exT6LCjhWJCqDM8wABiyLdXPy2y+gdnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXWhPVIM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E391606A338;
	Wed,  2 Dec 2026 20:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXWhPVIM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 270001F000C1;
	Wed,  2 Dec 2026 20:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796244104;
	bh=nZZcLzOSFT9jqUA1VtFu6sjSWAlCH7o9te8Ru0uTvRc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fXWhPVIMgGuVZaHKlA6zHUf8MS4eNyiP7YqegbUvZAUmv5BBL5aaQNflnZtjA6GsW
	 RvGy//VTXdHUD38XaCqLJgCKcFL49r2dYE5prKVUQraJoxfYwuABvIYN5LPr784vBV
	 /y7LqlrFp9ty+7ryJ2DTBLo9OYl+HrRTqLkb4J3HbIACcg8EK/SqGGpLbdSTGj5K/N
	 ZLa0aZPoSjp9nBs8YYbnnCvjj/ROgGMXwu5n999ge6UOc0cysxKu8NCNiI1Wyrzprz
	 HU9SPo2AIfimvKMp/NjkM0h2/2QUsQ8yIM3bv3qnJz35XsoCUcXCfxZuTQcq7DX5d3
	 Mt9VrWWzAtGgg==
Date: Wed, 2 Dec 2026 20:41:39 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: chenglong ma <longpareto@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Xie Yongji <xieyongji@bytedance.com>, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/2] vduse: reject imports backed by VDUSE domain files
Message-ID: <axCCbhn37aBxZFd4@gremlin>
References: <8c051ac47f91aa3c6583ab306b9b48f39c4a75d2.1796141756.git.longpareto@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8c051ac47f91aa3c6583ab306b9b48f39c4a75d2.1796141756.git.longpareto@gmail.com>

On Wed, Dec 02, 2026 at 09:14:16AM +0800, chenglong ma wrote:
> vduse_domain_set_map() rejects the target domain's own file by comparing
> file pointers. Sashiko pointed out that once VDUSE domain mappings can
> be imported through vhost-vdpa, this check would allow one domain to
> take a reference to another domain's file. Two domains could then keep
> each other's files alive.
>
> All VDUSE domain files use the same file operations. Compare the file
> operations at import time to reject any VDUSE domain file before taking
> a reference.
>
> Link: https://lore.kernel.org/r/sashiko-outbox-234880@kernel.org
> Signed-off-by: chenglong ma <longpareto@gmail.com>

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

But is this not also something to Fix:/Cc: Stable? Or not after all?

> ---
> Changes since v3:
> - Split the import check into its own patch as Lorenzo requested.
>   Apply it before removing VM_IO in patch 2/2.
> v3: https://lore.kernel.org/r/20261130095135.862-1-longpareto@gmail.com
>
> QEMU testing of v3 on v7.4-rc2 rejected imports of both the target
> domain's file and another domain's file. An ordinary memfd mapping
> imported and shared data successfully.
>
> Codex helped split v3 and draft the commit messages for this series.
>
>  drivers/vdpa/vdpa_user/iova_domain.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_user/iova_domain.c
> index 28a977248a0d..9955d66d9e83 100644
> --- a/drivers/vdpa/vdpa_user/iova_domain.c
> +++ b/drivers/vdpa/vdpa_user/iova_domain.c
> @@ -76,7 +76,7 @@ int vduse_domain_set_map(struct vduse_iova_domain *domain,
>  	for (map = vhost_iotlb_itree_first(iotlb, start, last); map;
>  	     map = vhost_iotlb_itree_next(map, start, last)) {
>  		map_file = (struct vdpa_map_file *)map->opaque;
> -		if (!map_file || map_file->file == domain->file) {
> +		if (!map_file || map_file->file->f_op == domain->file->f_op) {
>  			ret = -EINVAL;
>  			goto err;
>  		}
>
> base-commit: 44293796526f4343639f87b2acc53811c78b5d54
> --
> 2.45.2.windows.1
>

--
Cheers, Lorenzo
