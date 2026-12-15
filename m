Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335150;
	b=wNIEad5x5N22IkR/yhFC2Pyl2LzDK23kGiMfRhsNAWQCbploeOewKJG5qGinT/mMXh7p
	 DDkkIUamSJ5DMgT74J55e2OUxWqGhvngm+K7MrqiDuhRFcCnPb4jWeYvXtfz/N+KR8aYM
	 hLTci0epA3L6Xuh7IIAA+62y6pdjIqE0TjKDXwvGB3EsJW4ygVIJRWXejWiJyUzm4kJFy
	 X4dxOVJUyr7JzcMie1u5Dt1WomDL0bcbrfpUT2dd1sFFZ1bUuIPlwUhPt81GuB4da4KCX
	 darldo5G8qf/lD1ePvfMlBUjcofMMejlat4XbXytDEE/l5jJ+/WjfnUzdsu3vzbQP2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=o2O/UCl95tEX3g0bYogeUucWv/Kc8LykkzCwVRGyYx8=;
	b=eoWa+UoLxg4i0hEvttsQJ0Zm5xHsHYoRVEpqjrHTmqQBmvi3lfZNZYB2TYgFkAcaZJA/
	 gzXuu4CeVKY9bIMdqEDl9J3NX5xb7nL3rOonqL6YXtZrRjZuXoLlv9bCm6KoP1Phrlsze
	 X1cis8vjk88ay/W+rpAmw+GxLZZWeZBOAeRHffAtuitSAflUV9p9R6BixDbviIh+TFUqh
	 NQxekS9KSy9GLu8rfEcyOSd5pu3AGn/HpSbnxmhleF7Yob1S0g4hEvn8SJZ2CESG3iKkz
	 FgKBnFbzjHcmKv1+q7HIR70A9qT0m1wmFueUz/7FpcADe37L1Qmv/gXEDHNQsVO2nVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJhPDEcF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E93C606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 11:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E93C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJhPDEcF
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f269e335eso67476885a.3
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 03:45:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797335149; cv=none;
        d=google.com; s=arc-20260327;
        b=V+2Ve8jBCdYt42yAb7dSmesjjN7J3YULICTpD3HM4hMqmGOfASyr0LqM+kSdfbuu7W
         BYPZmQ86Lx7mQZE9Qu1bMBEywr9YuCWLSiRVY1AcjJ1UY7Zv/lHgb3Ux0QLCQyLei1O4
         jWU47q69rrPJl7akZHPy6ctgsKx7YahYjql3D0uTZswcsgEtRWjPRql9dMxXUZixV9EJ
         gzE8aZYRGCZLCPO6shqRbXAd1nvXCWKyh6nG2sAOKKjb/rU7KBOleUVY62bRTCGiUcbI
         Ho5CrjzOk+9AFC+Eml27uXVupnKuyUlBOlSBfNiFF3YncSOhS0ftsqHGVoOhmZFBRwCu
         tIgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=o2O/UCl95tEX3g0bYogeUucWv/Kc8LykkzCwVRGyYx8=;
        fh=pDh15veWxxvh2zusPbke34S3QG+lt0GFfEH+cbGgWOM=;
        b=onE9xPn4aYE1zD5b6+5JxJUTgfnYqp8TbfvmZq5IWo3L+Z4meV0l8UrVfJbEUT7kdC
         Ie0awyYva9YX5OxGdSxXFOJXU53ZNanX5CM+qobKfJ3hqShHvMxp3yMk+xJwac8TdRbh
         1Zt8A4w8E8I1iJI+Se0CeEbpFOUHn2uMtjzoCWuBzMAbzZi9mYHJzDLk6a3A+PlJjA/c
         nFbQ6v/A0yLCRUwem92oS5KTE0hJzH9gM913MRr3EqqYPb1mh8vb5uukRg04M9TSwVtj
         bgSUmdEhlwIcpq58gVGZWqt/L3ag2vS8AhN8LuMCg2Hyi4nlKX/4Vx5Bplu1Rzyzan+N
         MWCg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797335149; x=1797939949; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o2O/UCl95tEX3g0bYogeUucWv/Kc8LykkzCwVRGyYx8=;
        b=dJhPDEcFcqnGu1C23NKChegHQWKlTYUJzU0aEKaVc+TUQgkfwmDL8euySh7+i9LQsZ
         ZiLPSTpC7bDiW24D8zkHAQrdAEQWNsGkJI5MGf8IpZwIKUAH1tN/cHq6mbxqh7dW4RR4
         o2Q7f1SRiD1vkKIkcPsywmbZHKNDefHh4YeyVLGZOcki97OZTwv24OmzYTrPdVLyANlM
         FhfqQHnQb3RcdHb7e7WgBr9szt0jBpjQVa2wHQWoaKWPVBHgt79wbU8Ngqw4ZdU4CFkn
         LJpys1OwUVkJ6vn/Xgl4rIKfn2hFKu9q8sYZReN5wWysTKRxK16rpLvX/bcsTyUOAJn1
         YNeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335149; x=1797939949;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o2O/UCl95tEX3g0bYogeUucWv/Kc8LykkzCwVRGyYx8=;
        b=mbJY/yqVGiuBXdFzV04h3WjUwEJAGQ/l1Tj3yVsmEtdbhVAE1eNpIuek4NJu680KfR
         QAb7T023Jv0QSORiiPsmdqt7OGmSiOyHnKzvBF87esAIyM/H9NE15jFcajneJ9jpaWc/
         iPPNVIB0oO9gyU2avZBRZDH5Zn5w3A3FPllRd9nB09YuWD7f2jZm69I9jnaZ9formkSE
         11oxHgTbGTRiwKuWwObcB08g1cIiwd2+sKui5HrPM/sNQOI0iqpK+I5RllC4H0NlMy33
         0Z127K3VUEZk2ab1woaY63FlMS0CUqM+UnW6bSSNFrGz0nyCldXAMy/sf/e03X9jCy5N
         Cndg==
X-Forwarded-Encrypted: i=1; AL+hErHzEEen3bQm+zOy/W4hf2YrmpvOtMeZNtABCtrw4Cb+eebv/eSR/I2eSlWMh0SfSsEtwoOXrcyhK37fnNRtoQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGdnPEpF6g7+lywEQ+1NjEYb8QOZ0Qi3XyLFEspSbkCv4l+W1w8
	OqMX3sh6OlDPVMIqicfX6NzSRe9S+A0rrwMfqdoAuikX9KhKra/264EvDuCzdRIj8E887f1wgJX
	sLi1oMCpWo2CcJ6vEEWCBbhJ4UekVzqU=
X-Gm-Gg: AZFdTZfmL14VLCsBald2XvA6cZ5+G5Bs7sIOYrxnfJNvCKJWTcQiPT7Ea6KcznUtKcZ
	n0YQFTGMh0HcVAoLHz+ayL1K5+RIqNj6W2FIBfqltqfO9PQGfGhipJKs/6bBX0oKg7+oU25sch3
	pnwUMcH1SugUI1WAwgxRt6HEYpsAIJ69uqovjcuxAMO08BK54s5xSP7tcQ2XacLErrycJ7jrZQP
	8Ysyxrw5YUeO3Hm9437x46JXdXtCAgdvUDVTxjSoEumKMcIB5NKW4bProhrW1ixc4JMRxL3BXlF
	Q/70gmW3dqHZsSN8DkhB8nuh6iXhbpeXSOpMMSMtxLtjnWyx5i/M8781GB9zpgdrPqALbeiMt8o
	Nn8sTELqj/pZqYWm2fQupe10i7GhLHvuS1g+P0jPmpg679h2UEKW7yGFy1w==
X-Received: by 2002:a05:620a:2ad8:b0:94b:3ed7:1ffa with SMTP id
 af79cd13be357-94b3ed72709mr1299208685a.51.1797335147833; Tue, 15 Dec 2026
 03:45:47 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215022235-mutt-send-email-mst@kernel.org> <20261215102308.1054-1-zhaimingbing@cmss.chinamobile.com>
In-Reply-To: <20261215102308.1054-1-zhaimingbing@cmss.chinamobile.com>
From: Jia Jia <physicalmtea@gmail.com>
Date: Tue, 15 Dec 2026 19:45:11 +0800
X-Gm-Features: Aa3M54rmW63oZdunxn8_Iqqt8Ut_Yk1QYg8Y2juq0mHY9VXd4JKrVJyjyjEJHXA
Message-ID: <CAJwVaM+ttQm6uobMYucRbSxAXeT6qWRM8+OX3CWqQW42K3_PVQ@mail.gmail.com>
Subject: Re: [PATCH v3] virtio_console: treat the ports as unplugged after a
 failed restore
To: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Amit Shah <amit@kernel.org>, 
	Stjepan Poljak <stjepan.poljak@gmail.com>, Jiaming Fan <fan.jiaming@hotmail.com>, 
	Arnd Bergmann <arnd@arndb.de>, Rusty Russell <rusty@rustcorp.com.au>, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mingbing,

>
> Same bug as Jia Jia's April report and the variants in that thread:
> freeze frees the virtqueues, and a failed restore or an unbind with a
> port fd open leaves the ports with dangling pointers while the driver
> stays bound.  v1 was an independent find -- Jiaming Fan's pointer
> later in this thread was the first we saw of the April series.  I
> won't post a v4.
>
>

I just looked at your v3. It is indeed smaller, but it doesn't seem to
cover the HVC read path or failures before virtcons_restore() is called.
I saw Sashiko's reply, and its comments on those two cases make sense
to me.

If you have a simpler solution that covers these cases, I'm happy for
you to take over the fix and submit it under your name.
