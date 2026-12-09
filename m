Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840292;
	b=IJZkomQ42fVBVOcuu9/T/xGd9JICfAlWXkn3/P2NQpzmbpnUSxYjLK8Mtb6+Vxiy0U4X
	 rvteCa1LEIU7nq6+T/HlluXGNwIAj2EOMyzy49U/3msMadrxxBfh27+qMU8yWhlq9gubM
	 ve2/ZN+b5iynHSxCyYY/ljjDrTTc6EX65JuFxHzKMAQEpDSrMPD5jdISZUPeKwp3fvThv
	 XfWP6wHXJls5NGENPJwV3it3VlvMGWVsvl3kmshhYY2V9qcG/c3FL9DSIo+I++pZGzMUp
	 KbhTfdXaGNCBfgXQfA3ID9FcetsmHxBb3f2RY+wyex+PZoU8WPrb9DmuIkUIPFD3+Sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=gpta/uqnN4eiQq/3nuqUZkGpkG4f9QzBr8X/XjxweCg=;
	b=IJbSIhK7WgbN+r9R5jHqJ7S9fRWGgMFqFWi5xne1LSFFLzowXE75i9h9J03owHVmRf0b
	 WB76ayGvEeQDbHGAqrcvMUqKhrhqyRBDHoRvwuqfL6EnDm6bRosPVWeUPLD1vpIWQJHdS
	 VwENCW+hPstlovD+t2/R9cMa2UeQQHDW6KyygX+dXUQMi2AAy5q809XIVTr3besTk6sB8
	 pPb5KHAS/mW1Da1+SaUbkLvHkC2fzl6Gg6J0EFU4QOrgYpUCxhhjgNQ2rA5Rt/iApw167
	 kKiwM6+MpDBZCNLiESMjrxIEKkXbIW7T3MSyXADVUDrwm+jgOopaXUxpQziaeqQQtog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=oIoDRsCy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9057E606A32E
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 18:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9057E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=oIoDRsCy
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4ada9579947so742215fac.1
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 10:18:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796840291; cv=none;
        d=google.com; s=arc-20260327;
        b=dK1uoBSSJKIJOazAVFlcN8iiBrgcY9pCR5ih1eMUjAAaaM7Efvhhue7jIgnkVgYwe1
         2ZJiuQQFWM96xTtpxg4r02Wl71Q1R3Z2I1/6Goetb2qVVB90v1nuM9a4khT2uMah9gnj
         xdHUjk20+KWZ2PGHzDb0Q0mj8KZ25UMYUfgVZFreZWaheVaqXc5z/+/wZc4oJffu1XIV
         ESlQfluhjaDAo1N9POyux6TnFIFSC/KF5T6aQbmGY9QupKqZpca5MdnbMbxFke4iJ/CW
         DVK0f8zXYHqKxB8qbucObI7stK/rcAHw/eiG3QQ9kQ2YZnjJyprPzmILoiBMcpu56c4J
         Vvxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=gpta/uqnN4eiQq/3nuqUZkGpkG4f9QzBr8X/XjxweCg=;
        fh=luztoFU4hNHDlGWqjR2DrRr99dfnxvC8cCApz1Cp7no=;
        b=I0Uf+76KWng8RsR8oy7ac7XCOBng7Sv+ArzC/XYDVUDS+oxWvEoNXMykchjHxkd3hr
         i4hlgmL/bZ5DkpmUuZQxl3n4ifJlfuN64K3V1Q5WsMNo9fSN/zqFOfR2mrzusWyK2IU/
         /LlmYnPWzeMDpsMqAOA/EFZIFAKNWU1gnqR4rZcMQdt7lb+GQ8o/i6nsqOdsGRYvmCli
         p/GVg53XGqmNP2U1V+TXfO9RsTRYiosZd0kr1w1aliwi170hE4ua7yOx55/25pYIdnEd
         4cuHtliX4b70k+91adnyyjViROvLQao73Xtcpq7pJMvE/8r0tFpTRcwUfjiskbnLQmJr
         G/qw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796840291; x=1797445091; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gpta/uqnN4eiQq/3nuqUZkGpkG4f9QzBr8X/XjxweCg=;
        b=oIoDRsCyeyA4F/5/IJ9pv7EMNhq4vD+HEpYf5oPMSLOc0tWXIhGSpfqFMDoWvwU1vS
         lX2tyvm56hPqvuO6CJup4h1rt/ahRinM7VlphJwCLShl3KYgqjtSmbdVK5bPCeP6LuO1
         aIvDhg7c41+VJ4WCiKr9Pw15WPmakJZ5v2PHSRzlhatlNB6KD5Bw6wsdmBthrnx8kaqI
         yRFPKRTAqW9aDuXbU7z3mZQn87OZLMH8tQPCmWvvXFbO5mLAwmg8BR7JW2s4omAS9jmC
         CnbmXfdyzfvICBpESkMG3BzfPQcx4JJQwCg66WzTMnKBA1k+t+4o0XiXjlCdIS/6piYe
         NI9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840291; x=1797445091;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gpta/uqnN4eiQq/3nuqUZkGpkG4f9QzBr8X/XjxweCg=;
        b=Mx172W4lGk6VUM2c/J81bkoxYqdV/7eQPRyC0++OBfhtuZlaPEfz3JMJuorKZeAz9d
         xRAlmO6alaJ8bIyUQTVN1KLv7FRzsMjLAdhc2v5nNUloiiZnwcYwW4RfTwgb1h4LJmm9
         gPhzoHCDBs0ABxgWNGOZt7+TuAIEwTLgmUcLw4zoUnAVX2ZViOyIIQZ7V2riPp7YRt0q
         P0ceyRaS1AujbLf+/0XnPufsKATtoa58UF8YXwLf/ITZTaqFWjSkQxfzcdD5JA94sFSL
         IQ/KS6Sma3N409re1Neaf+ocqTOCFHO1mBKXxn1uVd4g+p89zY5+upAFyoPhzZ7DSOWH
         ImBw==
X-Forwarded-Encrypted: i=1; AL+hErERX+evB/Fkxlt4iKlosQwBDbkTGQbrTn/1Z53LfxrwGTkcMfh+kRgzlFMggvbxosT3uGiNNkGKbdp6y+t/ww==@lists.linux.dev
X-Gm-Message-State: APuU4Z+62oeOPTbC9B8RdgLSRHHSVZ08jH8eAJ6Ud6vis8HUSiXPqOz2
	st3qeThAeLy7jTTy/bLsfGhvVcRSEgQqU8jnxhYT+4EWH4MW5HGdLD1IdnLs+JiITgWC7KlfwIg
	7VIPYEKMABVAz5O++0ZzLjIjzewGQhEU2YS2UWfzm6s8=
X-Gm-Gg: AZFdTZe6U6jBeJOad4e99JqRUTZHyz3hnLL6gJ7Euczj3h5fLQzukiDTrMDv79NE4/7
	C93k0mL/Dt40sH5oAXOVnrtV34otZLnrrPVqHp44jVlPL+0gVKb3CsIiI9c11EsE/xDw3afVPdy
	o4y8sz/Ojie6Id69ofVS7+X+sgCqpY0iTQpmvwamELOrCdP0WPoQs1Fb5W18TNhKkNGYCBj5FRc
	+txOVFYHsu4rvb/VPBdtuC4f6nrGDcyFpt2F5U+RFDGZ6Z2rl62GZLtb95pgxS5vQ6Fla8SK4sP
	01yLY6UontKHBz8w9pSAiRANjRpFRrfDWMc05oFbriYlO7t6fBEjYSou3uwhrhJ4wYJ8NGbvMb9
	obexacXFiulLWCYIoAV2to+QLoDh9UsFKB37mAePd37Pz279kDVZNKWGrrPXLhT7IvFOD1xjZY2
	JzCar5TJLhVHAr+IqbTe46TK50nJyyfnGChsNNuRSxeNwrGSRh1gNrQnQ2ze80Bm++bKPyMdBE1
	1NhGIRYyXjLbaSk60v0ezxmYFhCqXGLVw==
X-Received: by 2002:a05:6808:191f:b0:4b5:5bfb:f25d with SMTP id
 5614622812f47-57f93e68d8cmr2693358b6e.20.1796840291264; Wed, 09 Dec 2026
 10:18:11 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 10:18:10 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 10:18:02 -0800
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
 Wed, 9 Dec 2026 10:17:57 -0800
From: ryosuke@ikotaslabs.com
In-Reply-To: <d7e3373f-6ac4-4b86-9c7d-c34c75cd1a47@rbox.co>
References: <cover.1796693971.git.ryosuke@ikotaslabs.com> <d3c53e7f6bab7d0c42d2874da22d2a9bd1407bbf.1796693971.git.ryosuke@ikotaslabs.com>
 <d7e3373f-6ac4-4b86-9c7d-c34c75cd1a47@rbox.co>
Date: Wed, 9 Dec 2026 10:18:10 -0800
X-Gm-Features: Aa3M54rwnyeeLtfPyUEf2Qnj_GhiDWkJacKUAZn7pgITNsz5sgPu85GY5sOzMgA
Message-ID: <CAN2NGG7PPMH_9K2K-MJtVmEee_dgCPFT9FA+PwMhrPHeM5nbUQ@mail.gmail.com>
Subject: Re: [PATCH net 1/2] vsock: clamp SIOCINQ count to INT_MAX
To: mhal@rbox.co, sgarzare@redhat.com
Cc: bobbyeshleman@meta.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	arseny.krasnov@kaspersky.com, yudai@ikotaslabs.com, satoki@ikotaslabs.com
Content-Type: text/plain; charset="UTF-8"

Hi Michal,

> Hi, are you sure you're fixing the root cause? This seems related to [1]
> which remains unfixed, as pointed out by Stefano [2].

They are related in that vsock still allows buffer sizes above INT_MAX
(up to U32_MAX on virtio), and the global cap question from [1]/[2] is
still open.

I'm not trying to fix [1] here, though; I see the SIOCINQ wrap as a
separate bug at the ioctl boundary. Today a socket can queue over INT_MAX
bytes with valid buffer settings, and writing that count to the userspace
int narrows it to a negative value. A global cap of INT_MAX or less would
prevent hitting this path, but clamping the output fixes SIOCINQ today
without relying on transport or policy limits staying within INT_MAX.

Thanks,
Ryosuke
