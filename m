Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343446;
	b=2BARB+oA+9r7ARbJw30vZzCxEM8UxmJISMhHGVF3aSoiTW7BdiQvSCDWNm9T6Kl/r2O+
	 1v8amdqkM/L0HCeP5dtxcRrel9m36AQfp6UCzhZS2LVshi4gaQArVTgzyxUrVi9auoBcA
	 Hn6cvNxHHnTN2EUmTSk3dKtzJC/XbdvIJLJy93PS5gkVr0eQ7WrVdvwlLUv3E+xwGtNyv
	 et1gGHlpcBve4VOeT42XgictR5G0uI7CdVoa93qZRKOIiy1VQVVjHgL3Nla0La7tAHaUt
	 ocNiG1Q513aRFPcKtnlm98971TIdNCIkG8wdbXC119g0ymJWk4UYC+7HsuAa1MkvuCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NIV1Ng1ot88oi0obtXI+T+ZDkxjXlqkQhtCM1BF1as4=;
	b=aUtMt1lfTLjtcDOVMM3IkmpjpsxBLfbke0hOr4YnOjV9fApnBe0bolvsjkojuwIkIAKL
	 i159eqalM7JunKkg4OMWQa3hsn82W1KGkDaGFhcP4yPIXtRIXuVVRBEA5yBb2NFCgUkRE
	 9AfZPdxhWOONsSdl7YB30cKiidVTiLoy6KM0TKiNZxp4lGgXvVFWShjSnZZEWn2LK5rMQ
	 P0BteePthNhmFXtxhk5OWfh1ewiQhzp8yDrzhwAslPc7tkBF8LhGye8Z9LjN6RsVcQPap
	 44x/obE1+Pd1jfowQzXYhJ09/MgNJzenH1b5gExXrnRUeqV7Y3jaD/VfQugbQMnKgYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkhikUH5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF678606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 14:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkhikUH5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F0281F01565;
	Tue, 15 Dec 2026 14:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343445;
	bh=NIV1Ng1ot88oi0obtXI+T+ZDkxjXlqkQhtCM1BF1as4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KkhikUH5KVJ2U9fFV0uJ6xs3ajVuLhGaRVqRrJncpLiFI1BuHtJrtSGcuWc5LWglM
	 xgoGOH7YdrO83mu4r6weClww8lgg3G63AIe+GGzBVEeBMvzuVVrNHfIg89yZ4EJ3vW
	 JdIIrEbkQyyhdsCIxBrNVI7J13oU3+WldkfO2xZrPt16m/klFUU6hSHrwoCEYjNpVS
	 VDup7nVClACrDWyrEulU4znnxSxfotRY6Zptjwjfw/XXeL3yWxoJ4Z74cm7Q0L+j6D
	 1hIZOu4A5Nvk57Q3f+//HGvCiDOEgGarlfoOXc9FWgPz4oVzvgqurytCLpzgh5d58E
	 k0+fWk2QKUwGg==
Message-ID: <sashiko-outbox-270758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 10/11] virtio_balloon: add DEVICE_INIT_REPORTED
 feature
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Brendan Jackman" <jackmanb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Suren Baghdasaryan" <surenb@google.com>, "Jason
 Wang" <jasowang@redhat.com>, "Andrea Arcangeli" <aarcange@redhat.com>, "Dev
 Jain" <dev.jain@arm.com>, "Geert Uytterhoeven" <geert@linux-m68k.org>, "Greg
 Ungerer" <gerg@linux-m68k.org>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?SHVhbmcsIFlpbmc=?= <ying.huang@linux.alibaba.com>, "Lance Yang" <lance.yang@linux.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Magnus Lindholm" <linmag7@gmail.com>, "Matthew
 Wilcox" <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, virtualization@lists.linux.dev, "Jason
 Wang" <jasowangio@gmail.com>, =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>, "Xuan
 Zhuo" <xuanzhuo@linux.alibaba.com>
In-Reply-To: <c5be31e888c7ddf1269e08f78d742bac969cdfd2.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
 <c5be31e888c7ddf1269e08f78d742bac969cdfd2.1797256779.git.mst@redhat.com>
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
Date: Tue, 15 Dec 2026 14:04:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] virtio_balloon: init_on_free broken on -EIO in
  virtballoon_free_page_report()
- [Medium] virtio_balloon: single length mismatch aborts page reporting
  and churns
--

commit 710013769ecb4f4cb9fb96dc703c1ddde183c2b7
Author: Michael S. Tsirkin <mst@redhat.com>

virtio_balloon: add DEVICE_INIT_REPORTED feature

This commit adds the VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED feature bit to
indicate that the host zeroes reported pages, allows reporting under
init_on_free without PAGE_POISON, and checks that each completed reporting
buffer was consumed in full.

> diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_ball=
oon.c
> index eb84ed9d93cb5..142f11394b6fc 100644
> --- a/drivers/virtio/virtio_balloon.c
> +++ b/drivers/virtio/virtio_balloon.c

[ ... ]

> @@ -237,8 +237,12 @@ static int virtballoon_free_page_report(struct page_=
reporting_dev_info *pr_dev_i
>  		wait_event(vb->acked, ({
>  			for (;;) {
>  				virtqueue_disable_cb(vq);
> -				while (virtqueue_get_buf(vq, &unused))
> +				while ((completed =3D virtqueue_get_buf(vq, &len))) {
>  					i++;
> +					if (pr_dev_info->host_zeroes_pages &&
> +					    len !=3D completed->length)
> +						err =3D -EIO;
> +				}

[Severity: Medium]
Does collapsing any single length mismatch into a batch-wide -EIO abort
page reporting across all zones and cause repeated retry churn?

If the host skips discarding even one range (for example, a pinned or
non-discardable range returning len =3D=3D 0), page_reporting_cycle() passes
!err to page_reporting_drain(), dropping both PG_reported and PG_zeroed
for every page in the batch.

page_reporting_process_zone() and page_reporting_process() then abort all
remaining migratetypes, higher orders, and zones.  Since PG_reported is
never set on the offending page, each later reporting wakeup repeats the
same isolation, virtqueue_kick(), and -EIO abort.

[ ... ]

> @@ -1229,9 +1241,13 @@ static int virtballoon_validate(struct virtio_devi=
ce *vdev)
>  	 */
>  	if (!want_init_on_free() && !page_poisoning_enabled_static())
>  		__virtio_clear_bit(vdev, VIRTIO_BALLOON_F_PAGE_POISON);
> -	else if (!virtio_has_feature(vdev, VIRTIO_BALLOON_F_PAGE_POISON))
> +	else if (!virtio_has_feature(vdev, VIRTIO_BALLOON_F_PAGE_POISON) &&
> +		 !virtio_has_feature(vdev, VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED))
>  		__virtio_clear_bit(vdev, VIRTIO_BALLOON_F_REPORTING);

[Severity: Medium]
Can keeping VIRTIO_BALLOON_F_REPORTING enabled under want_init_on_free()
without VIRTIO_BALLOON_F_PAGE_POISON return unzeroed pages to the buddy
freelist on -EIO?

If the host modifies a reported page without zeroing it in full and
returns len !=3D completed->length, virtballoon_free_page_report() returns
-EIO without re-zeroing the page.  page_reporting_drain() then skips
__SetPageZeroed() and calls __putback_isolated_page() directly.

Under want_init_on_free(), omitting PG_zeroed does not trigger
allocation-time zeroing:

mm/page_alloc.c:post_alloc_hook() {
    ...
	bool init =3D !want_init_on_free() && want_init_on_alloc(gfp_flags) &&
			!should_skip_init(gfp_flags) && !PageZeroed(page);
    ...
}

Subsequent __GFP_ZERO kernel and userspace anonymous page allocations
will then receive non-zero memory.  When want_init_on_free() is active,
should the -EIO mismatch path re-zero affected pages before returning
them to the freelist?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D10
