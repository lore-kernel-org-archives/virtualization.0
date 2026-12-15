Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343441;
	b=OF4MOk0E7hQ5QQ/RvqcibueikW7U5EyNf7J2NEj/f2rhJ0Lj5iqEiCKIXi9+RVK8Px2z
	 THTL3llcQC/6ohbAE83yYgXjLGPVAh+OrSHbtxuHXgY2qD8izuTYUsKMOA/6JhcUSOwDY
	 AI+IsFXOQ5542v6lPAvGOvmsNgOzCsuAso7o6KZCOwXp7U/a5zPIwGYNKCpYQgCAXh5Jn
	 HW8ITc2/LgGR9M8W9rbfr5AD7cFJhQQtY/xOaPgP4lOue2fwis2rHiSG9mO2XM4Qkx9Ns
	 /Warmi2I3FSlfctOvjDp4kRotfHKG1kdME9kgB/9F9twoJ4lR2DpcCLQDV08vpLqCjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GcWxUBaPpbkvoZ66hX5U9tHouhkqrSQV82m0E8MTQT0=;
	b=t3rE6ne4tG3M0Si5HGrk1do3+pqFuJlIyziRMWpw4fw7nxbCqunoxa5h7ccOxIdAiXe5
	 fUwn6PvAnvSLrb3SBYotM8W0hYT88QcpguKoSKPfzPkW11lrbbKbDLYybEwEiqWYJyOxx
	 iSHA5X7BN82fQWobUq7h45kSkFHIY0lj/d7ikFnoak5NTakRprNLC2joJJ5wS4OoLfXuf
	 blTEdaW7Tl7s4Z6eDLmV9bm137P+kBlsmegI7FGV2fD2EjB/LgS3tBHy/q/OI54zw0wyo
	 5hqhxUvX+afA+FWeuJdUc5g/dzs+SN9usONysRS6L6CIM0SzrAJRRc8cN2wbIY7aLsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE5Vzx6b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFBD606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 14:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE5Vzx6b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A01E1F00936;
	Tue, 15 Dec 2026 14:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343440;
	bh=GcWxUBaPpbkvoZ66hX5U9tHouhkqrSQV82m0E8MTQT0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kE5Vzx6bOhJVmqqHQTh541DR4VRNCsYdFTK334EA0+2hC06fZfn760qR3Cz2ve9la
	 ONYov/GKq1u3yCxrNOOzIXUqYaXNLfq3A5VzOLm+CjtNumav25uZBi3Yv/ckhfj54W
	 K/qh7Mw9bcedYHwHpfP5ySE7SOA99tJa+xY81SZPlCysFgEsKkKfEB5mjMU7iOMFWj
	 E2s3fHlslfR8CP2/SrKEu/D77Bk8AdjKms0ombLIvJ09TJTPOuGgYkCDFZtcKlbaJ5
	 ay1Kb/3Y7g1pzM9oRozuJxdj9VrouPw5U6hJqWPN8regUZ+LyhodQIItoLs3MiPtR/
	 lDdF7Qy2hlpQw==
Message-ID: <sashiko-outbox-270753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 05/11] hibernation: clear zeroed free pages before
 saving the image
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
 Wilcox" <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, virtualization@lists.linux.dev, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Len Brown" <lenb@kernel.org>, "Pavel
 Machek" <pavel@kernel.org>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <ab55971b5287e9714ae928b53f488f65882919f7.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
 <ab55971b5287e9714ae928b53f488f65882919f7.1797256779.git.mst@redhat.com>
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
Date: Tue, 15 Dec 2026 14:03:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] hibernation: undefined ClearPageReported() in mark_free_pages()
  breaks build
--

commit 65a6d424d04e7e6d0d703991f749e2a42e33fde3
Author: Michael S. Tsirkin <mst@redhat.com>

hibernation: clear zeroed free pages before saving the image

This commit clears PG_zeroed on free buddy pages in mark_free_pages() before
saving the hibernation image.

> diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
> index 2b32d882da5c4..15e308cd3e9af 100644
> --- a/kernel/power/snapshot.c
> +++ b/kernel/power/snapshot.c
> @@ -1278,6 +1278,7 @@ static void mark_free_pages(struct zone *zone)
>  			 * Free page contents are not preserved across hibernation.
>  			 */
>  			ClearPageReported(page);
> +			ClearPageZeroed(page);

[Severity: High]
Does ClearPageReported(page) break the build when CONFIG_HIBERNATION is
enabled?

In include/linux/page-flags.h, PG_reported is declared with
__PAGEFLAG(Reported, reported, PF_NO_COMPOUND), which defines
__ClearPageReported() but not ClearPageReported().

The call was introduced earlier in this series by commit "hibernation: clear
PG_reported before saving image".  Since mark_free_pages() already holds
zone->lock, should it use __ClearPageReported(page) (and optionally
__ClearPageZeroed(page)) instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D5
