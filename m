Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798666599;
	b=EfcbboRDnsM9qQu6EEiPWVIQWKpLaAu3A8VSohLHYt17fRMj1+16IFw4xBTEcoRXy8QP
	 1cDAZ7m+9P0RcO00rp5ena4982TsfjN+BiLXDcGuva6ry3bh2lpIHoBMAxcdrNbiD7lEX
	 eHxymH6eviLjVJeCgAK3kpdb0mXThdBz5xa1bYQ4aHq9oloMVMZH3IojLRUdqp1MRO888
	 7Hf88ENwOJCPHj2h18ZtdDB8R8GyLpzYW6UXzlTBkmtaNhq3Bjk++b9k9fHkR/Gqflgrd
	 tU52fuUuzvEL7h6+zf7EdNWHPfLGrph4bmtLQzlnGkn4iZuusPFc0Cp70QJ+dvPHUJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666599;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
	b=ZJh2S0Xpn6AtNwGkqCDUSbpfQf48V6vG6UBP8/tJeCteaN7LtLvHoy65XhO2+FG9U5IH
	 Z9XCeNsFYTCCpQpGoRvTDSTsY2svManJvqAfJVxdnuXNJCYiGvlPgflfywhdtjbGIkDGx
	 HjUtWs6v9qrQhkaT+F4id7PBOhnhuqPe2KXttpSOBdFKWFHCS9B/7a9nQ1zzPND+TcQ9I
	 HYuRXennugPmFNGE4dXm2baCFZ5t4VpRRw+Gjj5hNQQDcYJzpnXFqHeP440kFoMU0dkCo
	 teZbkndEdBUZOS0JVrwTTvn/hfI6CS++FcA05K36xqqg0+AIkT9smjRxaBMuDCczieQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dP4OnjIB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.138
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED026606A31F
	for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 21:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dP4OnjIB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 95B11805AC
	for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 21:36:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -2.05
X-Spam-Level:
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZTqgi704ar7A for <virtualization@lists.linux-foundation.org>;
 Wed, 30 Dec 2026 21:36:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 247988053E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798666597;
	b=BTTCJdtOjv3wqU2QsgevnZfkPh7UpjUtWrmj1uiMS2e4xPKlSZV7eYuR+XuURxx7E2B4
	 o4xzeq3CJ48PbgXZMy1gyftfg8TrMs1MPxNXGjL2yJXPORW39fqFkPPU6EpC+IJPyfzYR
	 PQ6/3w+xvxmcbcBz+mRa/3rV23v+JTgKSy1O3r/sOnXLPUrHvQ/g0mYXaDX0RYvNWzsS3
	 M4tjBwT+74RaLZMimJ7ublqhQR2a9wzW+RPBr+DpgkQV+hY8XlxE6yTicr0Id0USBueXm
	 wtosubpsXFU8TL8hDPlsKD29rgPwWRYfpxlRtjU4OOAVK4yLfNEl9nIffoCNWM70cXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798666597;
	h=Received-SPF:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
	b=jby1bnegb8bz/7cFI3/SwXjaF0bqdiCJ8HWNWDD6Ygq+QEL9x4e94oykx5vFhXqF9Un7
	 ToebrFJHPqZH7hs3OB+IHNrFBtZTLEMhnuqCFqCBoOOxwyxd7MA+ydRi0BHNnxbsN78Y1
	 BPgwAL66cXOqWn6BeR7VXuCeoDoNNEbHd2cGG8IjSBly98u7Dk9EChiAPTevQFAuVkhgJ
	 NNZKSqtS08eSOqExdg978P5QikNy1jmN4qaD6vx6AfGLVbhhtf/JErw2RDM1yAu5gynxx
	 XheGlH3ns3SUjcUMBtg6kYN9DFrgYVCwCi5UT90P+jcEjIpzzRWm3m+ckaJj5AwtbIw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dP4OnjIB;
	arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=mst@redhat.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp1.osuosl.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dP4OnjIB
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by smtp1.osuosl.org (Postfix) with ESMTPS id 247988053E
	for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 21:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798666595;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
	b=dP4OnjIBCaHkoMSwjvTeG/YalB+0whqQRCFs/BbFO9gOl3ad9EGgyav3gDEc0FUvc3CVcI
	BsdnHnMC0nCdT52Ur2fqXfR66NKKwAukVVLD4ZliEexpt7YynnB/ZGZ3p7F2uYW/d+Uyl7
	J7yLAd+GwiexZkkmqtGhpV0Lx1tFmbQ=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-520-JZgYQnRJPpi6R5rtop73wQ-1; Wed, 30 Dec 2026 21:36:30 +0000
X-MC-Unique: JZgYQnRJPpi6R5rtop73wQ-1
X-Mimecast-MFC-AGG-ID: JZgYQnRJPpi6R5rtop73wQ_1798666590
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bde266c90aso42205365e9.2
        for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 13:36:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666590; x=1799271390;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
        b=p3Wp5rBltzC7CPXAtL0I+ma5+GXdvt7EV5/Bxx1pFN8xV14YvwsHqShz4xa20PQV9H
         lnWpFebqmIlD0VR0rEJJiy4htzooRRvoJCt3gVIkqGxk4xpnZChhpnMSTOhD8DodEK97
         YUvfghFHVdhWIi1+RkSOpyorkgjMxkbODkVFfI9pXFv9pEp7dF0wC8UmHb6/kVt/xtm6
         sxd8pAu3NIlJSfCKNZn7O0XSLIxrVkw1e5NKNm8OVaGbvTz6FSiI3AOU9mO4V2/vOXZm
         3Zx57E8JT6yI4Dl2jDky8Z229xq5e4o1FwqG8BtnF1m0YVyD9y7eYbNDJErf4XWHStDg
         qcRg==
X-Forwarded-Encrypted: i=1; AL+hErFjU3+BfLODW/WeTfJCXqYqV+YBQyqDMVrZd9Rj07l1S0ZeRCN5ac4VetuHeIIjpOn3eKkqQBmPf+NwBDDj6g==@lists.linux-foundation.org
X-Gm-Message-State: AB4q+uGdiDs6BNwNvQqF1TtoMj34nxSHIUpjnJI/AA4jIFAWXF2Qrt1C
	j89oyoHTrJAgTPUg64cZ9C9LIIuWr2LiFynsxKifWl1xp/iSYB+uJiz/OrTNU9LHlD/HLhmd8Z5
	jJ8e2VrwGqSXtGebT0j/ECWSmrnnGi6Ny5+XGGu1q27xv3SQ0LDJ+GEM/BhkPhWGk4OjHzjZ9IL
	Y+pl2JHY0=
X-Gm-Gg: AZFdTZe2J16DeMueVvud9Mk7KGk9GZ3VAW6SocStBwAS4UvrWZrI4VhSjVpAsbu96nW
	hepGycylpN8Y7yYN/z0WmgmhWGaO25kYdbVNePoT1PKJru52NCW68z8gowt0FMk1SQcgutuSFQt
	bAliWbn+6cXZXlawlJ2FHlU3F2RDFjvvBV2b3II1dvV+mZtgRCtRVDQcGpUJlXS4mMa/4CkrStz
	mSXlbWX4tNjUDI29GHg7tPIj/hxfS/KbW0kxx9XRg6mmEiisfOVJOfeD3XGh7lsQlCj9nsWqg9+
	YS2v/KSjKGqZCMOWsWIJh/YNhR8G9j+KAFj0WieHtunlywmUiIlOPD6K8tjRdAjSoyEldEUrNH7
	+lPn9OWVA0g4b3/wXw5Pop8YEgdzFJdTzuE2ESb7oig/209DfH5tz
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr429429565e9.6.1798666589469;
        Wed, 30 Dec 2026 13:36:29 -0800 (PST)
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr429429385e9.6.1798666588933;
        Wed, 30 Dec 2026 13:36:28 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm957541075e9.13.2026.12.30.13.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:36:28 -0800 (PST)
Date: Wed, 30 Dec 2026 16:36:22 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: Re: [GIT PULL] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230163419-mutt-send-email-mst@kernel.org>
References: <20261230094131-mutt-send-email-mst@kernel.org>
 <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: a7R4BWKjywDyIUzXtRnm80rOqd7tvOm6llh75d1Wuo8_1798666590
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 30, 2026 at 10:09:00AM -0800, Linus Torvalds wrote:
> On Wed, 30 Dec 2026 at 06:41, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > We now correctly account the vhost kernel memory allocations to memcg,
> > which is the right thing to do, but of course there's always a
> > small risk of some misconfigured userspace somewhere breaking.
> 
> So this merge window I've been doing LLM checks of all the pull
> requests (ok, so some of them admittedly got more checking than
> others, but they all got "some" checking).
> 
> And that check actually says that this
> 
> > Tao Cui (1):
> >       vhost: account the per-device kernel allocations to memcg
> 
> is misleading or incorrect.
> 
> The commit changes drivers/vhost/{scsi,vdpa}.c but the message talks
> about vhost-net and vhost-vsock too.
> 
> Following the message-id in that commit, the original patch actually
> *did* change those other cases, but this commit only does scsi/vdpa.
> 
> I've merged this locally, but I'll hold off on pushing it out for a
> while in case you have a quick fix if it was a mistake.
> 
>                   Linus

Thanks for pointing this out, Linus.  Ugh. Somehow I dropped part of
that commit.  Question is what to do. I feel it's trivial enough to just
fix it up and re-apply, so this is what I did.

Pull v2 sent.


-- 
MST

