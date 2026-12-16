Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447947;
	b=4z0+CxuvDMO/NGRMm6bCWAOJYooSd1v83MnuzrO3n8k8iRm7uEU0XmlGI3oYsdAPVzsy
	 fKuiMvyTTCxpEImQwxme9c0L/y/L/b+joCbC+zYqhAyXNR/PCffYB2UOKcYAW3nszYbN1
	 y+EMHVliIjZcxGitm2pNWcyufzdnG7pxLPjWgO5MQhueHjLgQrx/n1TxYcpUjqRQiEBp/
	 i+K/iec+3bCi5Rzxs0AYjwMjinwhg6VGPrWc6pRiYArdR/4NtHrwOo7w7yuh0F+nIfpFc
	 w1AiX1dL4NAVWy1MrLvO3wlT0BsVSxU9A5tIPz4eCRWqo1kyj+FjFSAk2053whHTSYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=j1ES1PgrRWFIxCR+X24vlCPhkrQj0m4KOeuPNBe1INc=;
	b=OxeMkP+lRSbBzWEGs36PBx/GTu0NB9GYU2MgJIuPRRa/W0wZKydRMs4JhUaQxwg9cBQ+
	 Yjq1i+HNEAh0vVGhqMV+6WELqQyf0wwWarKaJLMJN28WM/k3lH9wgIBPf1qmr/5tNjNWy
	 2tFmODu4JNjKmBS3mOpPq+/qpNFic9tvtsEzifFefIbVPOr+FTp6YIAhnEDddIr8wC5ps
	 wSV4khD5lCZyrNapQEtN3pBZrGO1HNoBdYM4yF+ekZW4ETEl8j+CI0BnhJDHaSIKWhcbG
	 2i/fb07RGENQPgtTaAQVFLB1tNoj3DeXkpShQVqZ6PmE4E9XlZ8Vn/bTZ6+ph8NIgtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AsHrHlmm;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2B0606A320
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 19:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C2B0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AsHrHlmm
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so659576f8f.0
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 11:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797447945; x=1798052745; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j1ES1PgrRWFIxCR+X24vlCPhkrQj0m4KOeuPNBe1INc=;
        b=AsHrHlmmx0nyfKikOOWuOqZt3TQjebV26rKi2ySuvQY5Ko7wFVqUVVBhbiZbQeOgXR
         6Gtv/Fcy4D2HaLfCE2h2yX9BKFuM6Emq607JeVwf5IAS0JS2oaaoByBRP6HRuQGPX/UU
         3U4KW3m66OUztUa4pyiH+pt91KkunTPHlzo1Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447945; x=1798052745;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1ES1PgrRWFIxCR+X24vlCPhkrQj0m4KOeuPNBe1INc=;
        b=2smfkTuTFMjWK3ZkYiW19VFY0ryO2jn20gIberqz+45UNBeW3p6AKrANCFipWy7HKu
         3heAalamxTEsYADhffi2syxq025bWgpcTqombD/GoN89HMpi3wT+P5tTxA6wzprMvamN
         9b7DY5wIkP9c6/Ll2tj/yewaFlJw+A5g0hB83a6vHvwXVniYnrixKBwOCj/lNvb+p9b7
         psgIQ7XGn2okihszk0/kwA1zXs9lBkz2a1w3YhTdQhU00ieFF3xUoAd/ZsCznLF1Hb3A
         1pjksx/305SdmRgrica0/VCbWj7kemy+CwYu3/Svo7KAjXjUFq7QNWr1hMHy3ANmGsxO
         FlIA==
X-Forwarded-Encrypted: i=1; AL+hErFVygF6M0vklF5E2mVe6mt5tnqAJHQO8PFRVmbSU7QPNCugeV91Fc1MbxxD+ppOLfAbZyoLvVWEAQrTsTJcag==@lists.linux.dev
X-Gm-Message-State: AB4q+uFqFnqaO9tRbWX7lIZob/iAiyJWDPx0LlziCWCLbxz7FKnFqLCb
	/DAEREZpqYiSSFBVoQ+nI2bbifboqRE3NxYhx0FUMZDo2E1NTDxoV74ZKEa6pxW7PA8=
X-Gm-Gg: AZFdTZfdBwJbEBozQU1r7bPIL6SrYaiEVD5biIMH6gXtTiXhkHPjGyMnY2Fvue9YIN3
	nlrSQeXU0IXl6AxIh2ls+5BEhDXB38lLxHFv0Hexw70JBpMqR1f2eAAhfaqpuLB6atvnqvljY3l
	CHA7lwQYej0IRkgtpSTkqUawD40+ygM4Pkc4TT2mhQFCT+v69prCD5wC7ApYefcaTCX1YAdmmji
	+J6fSE7P6t8Qt8wWH/4TtJ41ifMnVwYJIeoz/ag8IuoldlJDmrSBaOJE/YOqF0CD0AX/KRKu9oD
	XdXPXm/h9eEZKe80IsFOnhoIgzS8Zgq1U0aZ4ox3GPATpmAKQZqh9zeAgpJQiTJ+xcTTdANqTaS
	Lh/wffsLz2WTzBYuXx6CA57FJD+TtDCt+1TqMznADq5q+8BD3mrqHcyM0mhUtCEuolNeLpFKbXC
	9DOeAgJ88N99g3/LpPPQ8kWVsuzeSQ15oIaUBVwubsbvYw7BAuHo3EyJI6lGnwg6O82N6u9LqP1
	gQ8DDe710vxMfCVCQOCxo1Ovangg7piKSPCOYT1V6EkFSn8fgSk8g9jGdYohaDzM+tQ6/HO9sGN
	g96gcRCG4ucUhHbvxXRVPt7uqnE2F217KBZNDiIxJUzEM+fBEyZGuaVNeYHtTqwRxKQcXDjNIld
	zDeoHJda6cmm/qM6/kKvQez5VNiwL+dKVFMgbabLWIuJK/aQO6buHHae0F3/7j9jYD0DlEpH0x1
	jackrIGRfYhB3bYy0mHUpVp93ELylmHiyIWREPBut/Nume42yRW1oRqDr9eciCqRyy3QpADam2f
	SZbaChgrk4hShdm/hJEla9JGVCVKhWKJUz/udTDbtPkYPJc
X-Received: by 2002:a05:6000:2289:b0:4a3:8b21:51c1 with SMTP id ffacd0b85a97d-4ea807b34a5mr7031979f8f.53.1797447945379;
        Wed, 16 Dec 2026 11:05:45 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm8612604f8f.19.2026.12.16.11.05.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:05:44 -0800 (PST)
Date: Wed, 16 Dec 2026 19:05:43 +0000
From: Chris Down <chris@chrisdown.name>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: miklos@szeredi.hu, gmaglione@redhat.com, vgoyal@redhat.com,
 stefanha@redhat.com, eperezma@redhat.com, fuse-devel@lists.linux.dev,
 virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, liwang@kylinos.cn, kernel-team@meta.com
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
In-Reply-To: <OS3PR01MB10251C872AA0E03BEE6F52BD2E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
 <OS3PR01MB10251C872AA0E03BEE6F52BD2E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Message-ID: <ayLhBzc-b5uZvNlj@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Jiaming,

Thanks for the review!

Jiaming Fan writes:
>> Let's allocate the request without __GFP_NOFAIL, and if that fails, hand
>> the link to the hiprio dispatch worker.
>So if there is a worker, why not defer all FORGET requests to the worker instead of maintaining two paths?

Fair enough, I did this in this patch to make it easier for stable. I also
wanted it to leave the case that works today alone rather than poking the
bear, but yes, that may be reasonable :-)

The allocation only fails once memory has really run out, so in practice
FORGETs still go out straight from the caller as they do now. The worker
only sees the ones where the old code would have looped in the allocator.

This also is what virtio_fs_send_req() has done on -ENOMEM since
bf1dd4fbe5b9 ("virtiofs: retry request submission from the worker on
-ENOMEM").

That said, sending every FORGET from the worker would keep the allocation
out of eviction altogether, and there would be no fallback that only runs
once memory is gone (which is hard to test). So if you'd still prefer that,
I'll switch to it for v2, just let me know.

Thanks!

Chris
