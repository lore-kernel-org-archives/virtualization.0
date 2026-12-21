Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823360;
	b=0a9JHxvJx+Oi7JMdsNnIOMEe37e+Fm2yxQW0IhvpRENR2Z24rrJ4GiKznoOoqH9v8Mg/
	 LmdseahSlwk2NySmPg0cLo+8sEidwniAfSBxbnd8WVGNclDo5LRC0fcaYEY/pAVu5txSz
	 DTw7ex5vkL/7wpltyBPQuLbazWd9ZQAUJv2yTP/rtRfTlaMJGnJ6zToPJLrFmYeIiMAYx
	 QelF4TDMAoy/BjI9/+dHd3OO2qmXyYzkwbUlTJPtmW06qFNyvHUzeP1vTQigiPep+YJUH
	 2zIIrtFoiFDRZqletIhXBgdV1zkOX1d3qKpF7fCigZ87zHjaaFM22RQnEB9FdFNAyQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=+YxWJo2YBXcq9r9pOd3O+1LaDxNz0C1LvmFuwjAb4XI=;
	b=XuUkDj07nGmHSgk405wES7bvhIt+6haPEb6Wja7bRKX0hlt9itDA7XdnYD5wFS7ZDII+
	 15GVFtHUp+//ivpnqzOJ73U4ErTDI8xpj8tO06BZNx4b9iTek1ClysaEFAWPDFmge/dj/
	 vEECZLPSmIXLbGacf6h3oZ7aBdLjaDfmms+t9n56IjwxJSnALfraR9uSFW08Gqw98XXuA
	 zJHd3GxM8uBawEPZcwV86LkX6kmqMHebZVuOfixZ8NLqDwIpEz3RaD3l3Vsc3z816bPgk
	 wR6M2SUIO1oQxQNevn6TG6ltS0qLZ/QgL13dj5u7xdAWvgblkD8fYB702QbD1xQ+UDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxZzaSms;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F06A606A31A
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 03:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F06A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxZzaSms
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f717c96531so4841295ad.3
        for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 19:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797823360; x=1798428160; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YxWJo2YBXcq9r9pOd3O+1LaDxNz0C1LvmFuwjAb4XI=;
        b=IxZzaSmsQtC3EO5xYg2d0k7iIhJE+S9y66u6cCgF6lxuAEhbUHL2/sKSwmzJ1vZjVM
         yU7tH703yH4v+71Iu+MrAcjHPjgJ1A/cTcltJudNQpzRPePzkSnaJhbPoUt/RMA9an0d
         sTcTa2prcXBvmQt+1hFy2/ZUjiS63vZO+M/GtsWDyLvIGT6mNTtfe2fxBS55u3MWyAqF
         jTKRWDKJa/kgKijSUg9r0uESkovFgB1pYUnr44tJciZ9FX4JBm0LsRV0EYSPyI0ypKac
         ZSLmR/ivjOEYcVJOUFb4N/ACCm+u+gRHYInYSDb4TWH5AqY//cJtH3mFGJbOyX468URO
         V1dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823360; x=1798428160;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YxWJo2YBXcq9r9pOd3O+1LaDxNz0C1LvmFuwjAb4XI=;
        b=lgEoYK5CsgMu2f+MIXavEn+WHA4+u/BSwOu/68oPPJgdgU5oGIWRCYO6FcKxM2nUzJ
         vhSE+9qyt7x6WWZN7fvKx4i+G3AhEdei3BOmfuOO6vsC+G2b7MCC81ujp6yua4L3d/NI
         GpEKYNE08iIw0v9GTb4ARmcUqhFz5lNvo0Z4Tz8fXG9VTV0X57XQeRUTB+cWINSGSXVy
         RikijITidOgyMKyxgIZpFsXFQDXZ1bCx5bY1ZbB0LsArB5/Ax1NcYWM6ZhdGFZnLWznc
         U/E65mV8N4ZryexSEsxMj5PFQtniJYnJhfJlQ+6uNXU8CdgPYBgtYyvRoA00/34SWEmE
         x0tw==
X-Forwarded-Encrypted: i=1; AL+hErEpVo/Vji09GW9IAZoRzSi+3q0Qz1U5smEDaxE79tI82FY3Pn+TGre3tqUwR2HjfkZAoFz7LeBuCJBDVKKnKw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGoEFn6paQ1/px4vLyghcv7aHs9iXOfSiVAWSt8U5Snrpqydt9e
	wFElAEYxmKo6YaRdtw7cnOrZe0u2WEoWQ6CgVe0ATJxrI7KV9cwK/ZU3WVhqr0TP
X-Gm-Gg: AZFdTZdNdIylCKiYnn6QawunNA3X0Hiwn4etUmEsIJuSXA5yFBftCaDPO7+ipt+u5Uv
	hk2zEDwrWZoTFStXh1oBgupNo6Ycq9CE64ojxJ+Rl5C10HU1vUmmJ/g1AveM5iLdqv3br/s9e2r
	B1VjFRQfyEbtd4RnQevcgS+aXJDPMlc4PzCxe3KOnG5hP6GhWnH+m9mdfqST/dUwHwQyuz0556X
	M2fjabN8BvzSy4jAU4OUfbMwOy7gn6STFVIzXs7bsnRCfZB6RNXujsq302nOr91xtsZnQTrpJmi
	JZ8D7mLV5lJe2KwLkup0mFSAHL1cY/AgwvyolqW+qbGY3Rx1oAQZjPtOjnbJUlgYfGL3BYdtpWl
	wE0Q/MC2ekiKqgNqDnczoliR0p4cBqKjBCHr+FVX85/ONRP6hrNqZ9xm+WhxqDQaaj2rtwZnqsG
	0qCZW0dNMfGs36NoP4MkpMCQSWqCfyo6H2TfRC+9TYKFx/k+5KP9jeNcL1f+l9nPsBMKjeT9Qdg
	hLsNZjavoWHVzi5dfXMWbWGwtJu+O/lS273vm3GdzlvdREZ75X8/JsUtoXBJvfVraXPtBhLnyl+
	GZzwj0XUF8omlr5gtBv/nZzItZREVd04cqELjRHQlvJYriixesEdOgzeLjdy/rsw94xoSTuiO6c
	MH/odm++za4rxoilE+a8q3SXfw7SHuqs8DmoNf6MCZIupNw==
X-Received: by 2002:a17:90b:530c:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b9b4058b0dmr3796020a91.25.1797823359862;
        Sun, 20 Dec 2026 19:22:39 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm3661329a91.1.2026.12.20.19.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:22:39 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Michael S. Tsirkin <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Eugenio Perez <eperezma@redhat.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org
Subject:
 Re: [PATCH] vhost/net: drop the second grace period from vhost_net_release()
In-Reply-To: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>
References: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>
Date: Mon, 21 Dec 2026 11:22:31 +0800
Message-ID: <179782335112.43049.1273559409760489423@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Qiliang,

Thanks for investigating the teardown overhead and sharing the
benchmark results.

Reusing the grace period in vhost_dev_cleanup() looks reasonable and
appears to preserve the synchronization guarantee introduced by
803b45f83129.

It would be helpful to explicitly mention that vhost-net initializes
the device with use_worker=true, which ensures that the synchronous
worker cleanup provides the required grace period.

Have you also verified the existing teardown regression tests with
zerocopy TX enabled under KASAN, in addition to the close latency
measurements?

Thanks,
Yaohan
