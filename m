Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305286;
	b=xKTtLTtjUZT6yz28xD+BdjAVsmUzCKsPCQmzx4r7PUksRBqfN1QIS93fid9EAynyleJj
	 Cbljr5+8tNJ1MrQ61D6GjGwSaYnSesc95XvvQphhpOjI5eCzgtbFF2OqhEyiThQzxa0Nb
	 pFOekHL3oYuofiEEWGbF8K3ZLYe8dAVcOdxSYYM1DXYpnpGUxxvDT68zoRzCei6RN4cE3
	 dzrFdCqJXHbjxqzm22CFD9RSW1bxx/VomF0wgYRddRYtXE+dReN+XlOv/sSAtM+WtQvEw
	 VerdMNVb97xazyEaR6r9zZFJjTvG3xyTVXwZfd8UdLgs72rmQ0MwL0ErDNwAQAQE0eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=hm8MWCZFYBj3BJqp6PN49dq5QWddoiG9eoCDC5px6M0=;
	b=OuAVR5ocxSb5AICdaYNJO8bOaXQH3yoLrzN/qY8xBN3I745430c6EjNhmIV5Z3pd7smI
	 z8IjCuLRKavg0t+rcZiqQvYrGAoPAT8/KNXdkkGn5ZtwIS8Q8qXxwoju19CVd9sCTuXgc
	 lItd5f3rMFn9lGlZ9zzs/qZmK0qbAvjnSu+ZeN8pA5gA+O7Kzrr6VnKwfDWS0Lk4Cnv1M
	 95WJAwNFK5f9AeEay3A/kwecNEqAF02z9V7lEOYxYeIlVaU1d7qfGQTQilUqLuESCCph7
	 E0IRMwXokO/5UrGT74E+B3ALLVfU0pIk25oBkjkCcR/WuFwIvVwKLvV1/4xjhx6Cgfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeQLfcfB;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B260606A690
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 13:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B260606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeQLfcfB
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b589050416so7990993c88.0
        for <virtualization@lists.linux.dev>; Thu, 03 Dec 2026 05:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796305285; x=1796910085; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hm8MWCZFYBj3BJqp6PN49dq5QWddoiG9eoCDC5px6M0=;
        b=CeQLfcfB6oJc5GfysEb1fHmNqJOioJxtvkINKobP9OovE1G1JRTweZCvb8oAzqid5w
         6kQp+7mDBlnXeXIe1Mrtr7jaT+iLcUFWGqpFmqx2wFCwaTNN8PpCwyPP8UaG6cGv6G/k
         JIrN9piPT9+G/xPtqENMbPr6xt9dfK70F2dfwcSTR5tX7piqM8oiMMaIPvyBBhCEAkYK
         pjntypuaIS1DVqwCBvbElwZciRKSqP96qHFs7NIXODWqT823Rf1uTwSz+lqGS88Y969m
         pIvKQiC7L+5jHOQWu/U8HaXsYe9ceJiE+0cKAUPGVMKGKvJ66ZdLyE0J++kiYchJShCx
         dkZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305285; x=1796910085;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hm8MWCZFYBj3BJqp6PN49dq5QWddoiG9eoCDC5px6M0=;
        b=KBBUMWvPl39OF+br90nHaUre0pifz0H2n/ljA1sa81SVZBv15JPHRuN1W2FMPQ+vPS
         nY4PfLfyMoI/zjHK9qV3CA8ca1x13goptdIjCI3GSyvpuoYACc8wBWS7DZ3zdsaxi0lV
         J6FKmPFj1bwLThMu6f9do9aEaTxsz6MzqEhvcX3MjXV9RjpgmXv8AKqp+BDhcPjD9OlP
         ItFySY4acxwi44KP72pOMwckp1CM0KFU3/OcZMB4N8bW9LGkCY7hf7vlxNTpShtUVfe5
         bJkBGylDlVGlM16/iyolfOxRGv+Tu+MGl92pWW/eayCy20Ip+Q1LfmPVJo4jGdfX6Jj/
         OgSQ==
X-Forwarded-Encrypted: i=1; AL+hErHe8z4gZM+0dxQllulfO6tNZ7VBkKNtVhRgMkT6bDoFu3phdL+PeG0MFN0ULGookgnV6e1RYkppMbfFZX7qog==@lists.linux.dev
X-Gm-Message-State: APuU4Z/+91NYvoCSUygcM+1aDUXDsjQqJ5TcTaqPbXZ+KfuR0CQzuSR4
	ULhX+Gt52D9M0R1w+iI/oseSisPjbh9xKK6fOk3zaIg6MmTrMv+pY90u
X-Gm-Gg: AZFdTZeZaPu1aTXb5D/dEeTxEMttaFUN9eC+kyhhnw8zRCJC/0aj3Uu0HCL+fA/cX+R
	+pxSyOG9VwUvcr0Q7YrYtccpXGHFMvVbVxBmiSJovs6QBvHKw3u1yvZ/LMhQi0KBWVC6//eDtH/
	GdMJIW8uvqlRRYDWnsAMHKRsaAXmfu0Qfk5iRtIdR/Rnf2SF3MVeMjf1lt7GGZ68g1nSbe5Vg4N
	2gH7TxIrcG2LLpXCb2lh53g40umGgeRqbjDzZMt3ukwiwMtwoJ7N/WBm9ymMh3SozvwojvQLgto
	9rB0NDHcD8iX9Crh/gciCqeoxtduEx9IhTrjIxkgtC2URbXGMKp6/j4vSVvLToGcGq4yZzC4etJ
	N/l14GJcyOswDraLGhx1sgCrqkK0vq8FhiXqQFl0G5FN7OCzj1bzJYGdLLux4tNER7p7tqk9iXn
	7kWN2RUKtUyLZm/BVTZogsStKN970RpSGwBP5r25Tn8eGlfpnmOXfcDoLNh7mbMOW2eE6pCzQWR
	gX0uXBSsy4iwaNkG2wKW5lZmonJ2SpaNWkkg34QaUE5VzXjrzD0sZX4RI+HejNpAA0Tu/amrSdg
	kpyX+gjVHIq8FrYBCJL6TRBAIlYuI/omsivRNZ25P5gwL54EJ0SxyPxwWuAYRwuSGBqvIEaM9wF
	ewhvFAVrXglX3JDXJHcp15FnUMw5vnrF5pqkYb4HGpcKcyTsjPbg=
X-Received: by 2002:a05:7301:5f14:b0:387:403e:860b with SMTP id 5a478bee46e88-387403e8e3amr3297236eec.36.1796305284565;
        Thu, 03 Dec 2026 05:41:24 -0800 (PST)
Received: from [127.0.1.1] (M106072044160.v4.enabler.ne.jp. [106.72.44.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm89309842eec.0.2026.12.03.05.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:41:23 -0800 (PST)
From: Krzysztof =?utf-8?q?Wo=C5=9B?= <krzysztof.wos@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Michael S. Tsirkin <mst@redhat.com>,
 Bobby Eshleman <bobbyeshleman@meta.com>, Jason Wang <jasowangio@gmail.com>,
 Eugenio =?utf-8?q?P=C3=A9rez?= <eperezma@redhat.com>,
 virtualization@lists.linux.dev, netdev@vger.kernel.org, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH] vhost/vsock: wait for RCU grace period before rehashing guest_cid
Date: Thu, 03 Dec 2026 12:13:52 +0000
Message-ID: <179630003262.439139.12879743486189024236@gmail.com>
In-Reply-To: <axFG8LeimFx1Zrk9@sgarzare-redhat>
References: <179627895906.335073.17960904565008606745@gmail.com>
 <axFG8LeimFx1Zrk9@sgarzare-redhat>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 11:43:29AM +0100, Stefano Garzarella wrote:
> 1 commit for all of those fixes?
>
> BTW it seems your LLMs are founding the same issue in the last weeks,
> so, please, before posting a patch, can you check if there are patches
> fixing the same issue?
>
> Please test those patches already posted, and comment on them if you
> think they are not complete.

Hi Stefano,

My sincere apologies for the duplicate submission and for bundling
multiple changes into a single commit. This is one of my first kernel
submissions: I checked torvalds/linux HEAD (d06ce6f1eb5e) without
checking net-next and lore.kernel.org/netdev first, and I should also
have split distinct changes into separate commits. Going forward I will
always check net-next and lore/Patchwork before posting.

Please drop/ignore this patch in Patchwork in favor of Nguyen Dinh Phi's
merged net-next commit c68d8b4cb2e7 ("vhost/vsock: annotate lockless
accesses to guest_cid") and Bilal Hashim's v2 thread
(179614298864.2872.3567081270371906851@126.com).

Looking through Bilal's v2 and Michael's hlist_nulls follow-up there,
two small notes in case they help that discussion:

1. On Michael's question whether synchronize_rcu() runs on every VM
   boot: on initial VM boot vsock->guest_cid is 0 (kzalloc'd in
   vhost_vsock_dev_open()), so synchronize_rcu() is skipped and only
   triggers if user space calls VHOST_VSOCK_SET_GUEST_CID again to
   reassign an already-configured fd. Still, holding global
   vhost_vsock_mutex across synchronize_rcu() blocks unrelated VMs'
   vhost_vsock_dev_release() and SET_GUEST_CID calls during that grace
   period, and leaving vsock->guest_cid non-zero across synchronize_rcu()
   lets vhost_vsock_handle_tx_kick() keep accepting TX packets with the
   unlinked CID until guest_cid is updated.

2. On Michael's hlist_nulls sketch: get_nulls_value(node) != bucket
   catches cross-bucket moves at end-of-chain, without needing
   synchronize_rcu(), if other == vsock returns early. One subtlety is
   same-bucket CID reassignment (e.g. CID 3 -> 259, both hashing to the
   same 8-bit bucket): if two instances in the same bucket are
   repeatedly re-added at head via hlist_nulls_add_head_rcu() without a
   grace period, a concurrent RCU reader positioned on them can bounce
   between the two nodes without reaching the nulls marker. Also,
   hlist_nulls_add_head_rcu() updates n->next via WRITE_ONCE() before
   publishing head->first, so rehashing an existing live node (unlike a
   freshly allocated SLAB_TYPESAFE_BY_RCU node) needs smp_wmb() between
   updating guest_cid and overwriting n->next.

Thanks, and sorry again for the noise,
Krzysztof Woś
