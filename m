Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343447;
	b=K7HN4X+5DWUV69p2/kSBJFJAmMt6TGZ+mi+ptHExLigJeO3gvW7Bswvq8nbYBcz+SNUD
	 DI6u5/CD6VS4hFlSoBBqFrT3846w5uv1+uasyODqXH1ijbREI3fe45MomrNL0zzUWzoXv
	 s12Ro16wqRAuhn5EWC3RUS54qWEGiQiMnFUOOuljnv9xJgXhMc1WcLBRRaS2ktce+2EpZ
	 Dp41OgfddhN/VYu8iLuCky7MVEbcj5R1BHmx3skHIhh0lF8D/HcjnzyXTtRARF8+cKxI3
	 hbEuwAV596b28XT21iN8rdqzDnM8kS9Oe8owcX7WYP9Nvdh1UE0VMa6CZAWJlPolRyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z/mEJz/zC9OmIstKDQVnAt39phv9O+fZSAjZ/Cg8EsA=;
	b=iOSzs/TEp1NJfCeVBiO9912XE44U3pH9CNXOvU3koxnuHQzJfU8qBRM/E8g9BA2wdlyh
	 eC3sDkrvxin2XFSmSq9h5SevlOy7A8HrjcIbmhjcnv+yjnLcFFTUNLTTET05X4G6oqzGI
	 mNd43qJSKigRO+jBNlei289l3IilhR+ewdSzGRY8p6B/81CuASUZRU/qAzr38n4uiAjT6
	 LLuK7c/YSiHckSkF8kOcVFWoyxIjgRJ3C14ZDiGMRjmb2OJ3jdwCqgL5W/ATrnK7sKB90
	 5/Nwoi81I/fUe3jQQ7yxXS4nPzkFNde9fG2xP6TCOrV4oJK1kF6+NXaZ00q4vmxiAmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H+6Aup8/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81378606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 14:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+6Aup8/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F41EE1F01566;
	Tue, 15 Dec 2026 14:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343447;
	bh=Z/mEJz/zC9OmIstKDQVnAt39phv9O+fZSAjZ/Cg8EsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H+6Aup8/e36HL6h5Bme0iKWTolrI7x3jCjq1tiwLkFwqU3Z5zAEltvYOs/KnAMOYG
	 9D/+p/yZQ4HC4O52lTr05FoTK2xcequg62stAq2ibm/X4fEY3ZzsNJZuRqO0Ti6qvi
	 XCL/tZDYd5kkFN03vsw7VYIy3HHTV/5uTBPmZ3B6lE/00wWkGyHhxjod78wp/mAraq
	 xm9EFefHPKnRqdWP9SwjbLnyxuJIf6/2Z98Bg1bGx2uk8bdXQaums3LfurA8tbVwLk
	 8BI2S4XbfYPrDoMk0c91TK+yqzTMAspDLcGCHe+GWFSgYD6LAV45Y1QaZqHFa205r+
	 TfZe3o07uxV3w==
Message-ID: <sashiko-outbox-270759@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 11/11] mm: page_reporting: add flush parameter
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
 Wilcox" <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, virtualization@lists.linux.dev, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Johannes Weiner" <hannes@cmpxchg.org>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <0c63d47c27e29b21b3511d7c516437a2fda517ab.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
 <0c63d47c27e29b21b3511d7c516437a2fda517ab.1797256779.git.mst@redhat.com>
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
Date: Tue, 15 Dec 2026 14:04:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: page_reporting flush can miss or delay requested
  reporting pass
- [Medium] mm: page_reporting: flush holds global param_lock across
  blocking work
- [Low] mm: page_reporting: flush returns 0 without device and lacks
  docs
--

commit cd45fd1de811ae1bc3741c081330f401f6556510
Author: Michael S. Tsirkin <mst@redhat.com>

mm: page_reporting: add flush parameter

This commit adds a write-only "flush" module parameter to mm/page_reporting=
.c
that triggers page reporting and flushes the delayed work when 1 is written.

> diff --git a/mm/page_reporting.c b/mm/page_reporting.c
> index 841dcd64777d1..31331df565c44 100644
> --- a/mm/page_reporting.c
> +++ b/mm/page_reporting.c
> @@ -360,6 +360,36 @@ static void page_reporting_process(struct work_struc=
t *work)
>  static DEFINE_MUTEX(page_reporting_mutex);
>  DEFINE_STATIC_KEY_FALSE(page_reporting_enabled);
> =20
> +static int page_reporting_flush_set(const char *val,
> +				    const struct kernel_param *kp)
> +{
> +	struct page_reporting_dev_info *prdev;
> +	unsigned int value;
> +	int err;
> +
> +	err =3D kstrtouint(val, 0, &value);
> +	if (err)
> +		return err;
> +	if (value !=3D 1)
> +		return -EINVAL;
> +
> +	mutex_lock(&page_reporting_mutex);
> +	prdev =3D rcu_dereference_protected(pr_dev_info,
> +				lockdep_is_held(&page_reporting_mutex));
> +	if (prdev) {
> +		__page_reporting_request(prdev);
> +		flush_delayed_work(&prdev->work);
> +	}

[Severity: Medium]
Can this return 0 without running the requested immediate reporting pass?

When page_reporting_process() is already running, __page_reporting_request()
sets prdev->state to PAGE_REPORTING_REQUESTED and returns without queueing
work.  flush_delayed_work() then finds no pending timer and only waits for
the in-flight pass, which re-arms the delay timer right before returning:

CPU0 (flush write)                kworker (page_reporting_process)
                                  state =3D PAGE_REPORTING_ACTIVE
__page_reporting_request()
  atomic_xchg -> REQUESTED
  (returns without queueing)
flush_delayed_work()
  timer_delete_sync() -> false
  flush_work() ... (waits)
                                  atomic_cmpxchg() sees REQUESTED
                                  page_reporting_schedule_work()
                                  (returns)
  flush_work() returns            <-- requested pass still delayed

Userspace gets 0 while the pass it asked for sits on the delay timer for
page_reporting_delay_ms (2 seconds by default).  A concurrent
__page_reporting_notify() can also swap prdev->state to
PAGE_REPORTING_REQUESTED before calling page_reporting_schedule_work(),
allowing flush_delayed_work() to return immediately with zero passes run.

> +	mutex_unlock(&page_reporting_mutex);
> +	return 0;
> +}

[Severity: Low]
Should this return an error such as -ENODEV when prdev is NULL?

Because CONFIG_PAGE_REPORTING is selected by balloon drivers on standard
kernels, the flush parameter exists even when no page reporting device is
registered, and returning 0 leaves userspace unable to distinguish a
completed pass from a no-op.

Exposing flush via module_param_cb() also creates a page_reporting.flush=3D
boot parameter that runs before any balloon driver registers and silently
succeeds as a no-op.  In addition, unlike page_reporting_order and
page_reporting_delay_ms, this parameter is missing from
Documentation/admin-guide/kernel-parameters.txt.

> +
> +static const struct kernel_param_ops flush_ops =3D {
> +	.set =3D page_reporting_flush_set,
> +};
> +module_param_cb(flush, &flush_ops, NULL, 0200);

[Severity: Medium]
Is it safe to block in flush_delayed_work() inside a built-in module
parameter callback?

CONFIG_PAGE_REPORTING is a bool, so param_attr_store() invokes
page_reporting_flush_set() under the single global param_lock shared by all
built-in /sys/module/*/parameters/* files.  While flush_delayed_work() waits
uninterruptibly for prdev->report() to complete with the host (for example,
virtballoon_free_page_report() waiting on vb->acked), every concurrent read
or write of any unrelated built-in parameter stalls on param_lock.

Holding page_reporting_mutex across the same flush also stalls
page_reporting_unregister() during balloon device teardown.  Using a
dedicated sysfs or sysctl interface outside param_lock, or triggering the
work without flushing under these locks, would avoid blocking unrelated
parameters and device removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D11
