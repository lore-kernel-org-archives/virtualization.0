Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796674450;
	b=FxI/vZyb01U2JfkE3T3vPK9PrwZeoLFqjAPS2KBxQaQXBwxjqmWnuI7agNXFsiB8zvh9
	 U9MtNvvqi2vSDumKAW13vaAU7LaYdpfDpZ36fyLpWOHI1HJVurrwpfyKlrxOvpPOooBwF
	 F/hoZixB3zdpOCRNM74W9bRKqBW6BMr6qyqRppIPBscXaMau+OINTePJFNcVa3kumc4iE
	 FBViuXh/NoSt38OWexW1ezGFl03UvyntSP5QjmfasR3FJ76o0Zz1EaLxlsui5+7/bGJ6b
	 EKM1e8tU8PShQbpynYLbsgAFcf7cnRlDhJO/acPweEKAps/lGaT1hT8iF9RXopYbFMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=yG+WJPUxVdz6qwH/HCREfyZiKi8WZoo/lf9XA7yszuY=;
	b=oEdZXNk/kun1Is0MDhNEKiM0LHzPKAzc62HK3mCVqEGkN6rnLuj3XaZ2OlPT1xze28LF
	 TbTsKoUx24Mi0ol68Q0Rk1hdbWO5hTSdKGPbE7Ba/p+r53W3c0nKq7KvHmixial7oWQzA
	 KL0tuLkogvsP2E8jmSxWHB1m3qcuvRhvZO3YODhJ3H9sjGR6bRDP9VawuOq0RtwGZdiXo
	 uGBIE4irnrW2gH8b5T86pkt9nidE1AG/TJKkjkwI3wpcutfYS1XSytPEGbEZKBh5m3OkL
	 gp64K806lYJn2o3ADyezkwf+tBbproacf3Kl8bqiO4J9bbiMzJPlwWvfcxObL3RCUtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=IqJzGS6d;
	arc=fail smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E84606A31C
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 20:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3E84606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=IqJzGS6d
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-53ec92375d2so1691250b6e.1
        for <virtualization@lists.linux.dev>; Mon, 07 Dec 2026 12:14:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674449; cv=none;
        d=google.com; s=arc-20260327;
        b=Qqk26uv6QAyHrX4AMKRTeKJ0rRRPm/yI9cciT4JgMFkgHH1XGS6ajbX7xYUf2nYOBU
         xbEbmmbPDr2y+YSMvaeLSCAnUjCbKjc66Ni/eFltj6o2L/7JxvNHsCW9TpkrVIVM7FA1
         5bm/J0CwIT+pJaCEnbBZAzRV8+bz+kKuuQKnRa9Im+16JUvNXQw7uKfeZeq5y82tJ9Ze
         wiTkhJ+N4LoHipPFj/4IseSj9HI1wXeQc3Rt+WLKZVcHwfAcyUtgcCssfVFuZvzo4glo
         tEnGO90/34amlGY9J45aYz4nC01LY5ScuJ5tS4fjIS3xjGnx83FhETnqzT4HuBhvifhX
         wJWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=yG+WJPUxVdz6qwH/HCREfyZiKi8WZoo/lf9XA7yszuY=;
        fh=qx9HmrklIRAzppbLCvdlHx4zmeGOYKeSunXjchIIUkk=;
        b=EoVUTnM6J/ZssGmb9dBELQ++YpwxkxUPuwo/G4YqBmCqNc1kvsDuA6DxQpKSII/S1A
         O8VMENoOOuguh6Qmk+g/wE2ljMLXdnCN6q88ayqfoerShngpumGNFkwIezRBj8vTuBpN
         9eLFGOLqLqdZvOhjgRcXgFxD/yDyLFoB93mwTd+ZQa8ixswxpsY4gfcfNcT5/aqz0BEh
         0AYrcB4Ptee5fa7KaSpJqfs3E6YMziSKwnvnY9YmNU4kyyGCqK5uc2iH/4uiXxYkdAoy
         Qlyb+IdTmOS1rme5uqXPc62ZMnfBJPK7QZQpvzFi3G80inJEvLcVdEN/T68ZJFmTJ0+V
         wiIQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796674449; x=1797279249; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yG+WJPUxVdz6qwH/HCREfyZiKi8WZoo/lf9XA7yszuY=;
        b=IqJzGS6duGUazEnRRKvWRC+Aa7fK+mISewUsL5t/FbJax1fdv84LNkemMCahgOf4uE
         jldbsLtxCfJZK//Ik1bgaCE8cNZJCMOuJRyj5zSmEHQ+A4NaS/sf7RTH5AJ2z5aRlSe/
         BRSsFulC5KD8ISorel3nscNHz452jSynGlhZ8br9ty+pOy10nMdF05AdPCI4218J8Tn1
         KKduNL9bxuMJwqTxeK6uCv4HZZvztcPg3ygH37ryvtQi0tf747WNlwItCZwoQbN0LnRx
         V2A3p1Ga3h7q9sBlapfhkCbqXTqcUULinqkv0ZAnRsMXwMrYf5g1IafhDtDd4nvhBEHB
         eLPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674449; x=1797279249;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yG+WJPUxVdz6qwH/HCREfyZiKi8WZoo/lf9XA7yszuY=;
        b=uwrUag2NTjl7+MB5x0Or8evbZrYcHglwztz/tuDZsObw+Acvr30GnbnsCZSpDnzKDC
         vtjMZiUJ4qmRxptUsefL1zkw+JEfqvx5yN2ZsEcwb4qyS9idHQZN2VXJ9KYe8jEaOxJd
         pi5HjzIlEWkOdteRhxf4avSI3hxUn8K7BQMArtdwPQXyk5ZRaC/YRYCoZzCbUC+LrfSj
         j3FdhXGn1CZwYcXhSSflTWUxkfY1KPB6JdBf45QM6H1bIDu/fwzA/rhGVWdBUOtL9n+Z
         P67F74IFqQMh96oAY/AcWP6+pNJx6i3EqtP0BbED7aAr0uPRha78LcosSzWtnJ+X3oMj
         1f3Q==
X-Forwarded-Encrypted: i=1; AL+hErH5UF1+qu2t5zrGk3/YWzudfUkUpZIdkI85xtpF9+9NDHg075h8yXqXnrRKcFIQaVRj6jwPkuvfII1z+iPF6Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z/PzC7gOLiS+dAxUxBj6eYmIGs/+65WIptRAKttzO3DOvBLXBhY
	51V3GZguz1flyUK9y2G8aDIXcbyTOiGRwhmDVp5fMprZGNRDaP2lNXczyQqABrp5eiQs1O2teKH
	nxCPsRfHVMXrHj8AScD3Yg2Rar3553ggHuFwaby8ZMe8=
X-Gm-Gg: AZFdTZe/oI1ZRAPJKCbr4dJwJy0PbbpXuduoHYnz5I9hwEsHgiiY68YM7GlCy4RgaMx
	GhrZhBkP965jjOZYovcdu2+JzWpLthsH2AQtOUqzgoaPrNHaqmbAh0MP8xKa6Y727pyzkfGoLe0
	3VO5gRjs7pAjr9vm4rS/nYfkUTzZ8YH8qBOrFqCACO7DFWj1AYYD8BsinJZfh/5sPHsStcMqE4N
	rNjfkxbou5STVnaU0rqJYaglOiyIaybsx3uUTPt3b0by4rYj65ZA8x3CelDsf3j9qcJ3/yDkfBY
	ipVZPR5PtxsmmtsvfJig5P31gxZ+p1J2KJNWZtUZKfXb4ioy/vYoEWvGkPNYZeavsJZEO+hqCcL
	GBFPugqxUOnBBXWKfa0mbYXrDEb5WxgJWf/v/ebuOlFp1AUVzprYWmDYUBZ08HOr/99O5gHOW+Z
	K2QMX0fBzii0q0SLlyktFcmDZvrzuJz2K6bvM58qxdvJ8t/NUBy+wwJrtwgJgZvhRVAfNTw6Quc
	8VxjYjliYiCzPFwYG2HC4NmkvMq2dAhTA==
X-Received: by 2002:a05:6808:30a9:b0:577:2255:61b5 with SMTP id
 5614622812f47-57f2071b53dmr10680074b6e.30.1796674448944; Mon, 07 Dec 2026
 12:14:08 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 14:14:08 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 14:14:03 -0600
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 7 Dec 2026 12:13:57 -0800
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
In-Reply-To: <axcF9lQeP3CMkhe6@devvm29614.prn0.facebook.com>
References: <CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com>
 <179640224249.3305.2809250812772533091@kernel.org> <CAN2NGG5MQMDDwCmQRxLEwOCpjKHRPv6rhhnWFo+v0+4u9kJcjg@mail.gmail.com>
 <axcF9lQeP3CMkhe6@devvm29614.prn0.facebook.com>
Date: Mon, 7 Dec 2026 14:14:08 -0600
X-Gm-Features: Aa3M54rgQcAss89oE73ghJuU87LNhqz-bUDdDcwckX_4Zibl-h_D6rAqyeZs71g
Message-ID: <CAN2NGG5VFcWfZ784KkdH8RRmzumwBVLWxs1by_Hs2FUEwUPbew@mail.gmail.com>
Subject: Re: [PATCH net] vsock: avoid narrowing the receive queue length to int
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: netdev-bot+sinfo@kernel.org, sgarzare@redhat.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	arseny.krasnov@kaspersky.com, yudai@ikotaslabs.com, satoki@ikotaslabs.com
Content-Type: text/plain; charset="UTF-8"

Hi Bobby,

> Would it be possible to add a test for this in vsock_test?

Yes. Since it needs ~2 GiB of memory, how about making it opt-in?
If that sounds good, I'll add it.

> Possibly an SIOCINQ test too?

Yes. I can add that too using the same setup to check that SIOCINQ
reports INT_MAX with the separate fix.

Thanks,
Ryosuke
