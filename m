Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796501864;
	b=Eznk8suu9dgIa3rLafmMkXd8fCD9S9HWunWMrM/nL3Ofc1Tbe8LbyEjseYAXv9rgKOAQ
	 avkpgIiiNCjrk5UT9MYzoWFHS/EW64K0g9T1m4JRB8Htr3mpO7tkXYrKDtWxpjzcGoMXU
	 P2hraU++s9bXlHRazYs/0q4Nl4E1dND9sdmS5xH3cBqxZH7lEue0yUSTGZl0F9Xqndd2W
	 MJ8E0zuYKWopiU4SwCqavmWhRAIU5Bnls7+Sokc3dlu7RYDfgB8G11/UcK1HxmjlNPtks
	 Q5ky+PmN1bY3QFu08WS5ZrS0BbL2FxumMSgLDSWY7jNhQutoof8t4iPKxLzuCu3xEmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=YzpgHPFhnbCs4X5mqkwj8OJuB3YKkRRmErcOpmoSguo=;
	b=GXVydqF6KnfbGGnwPKTwwQsc8ODIAmByn8to/ly5QHaxlKxcmbF/dEKPMhx2G/oSYjtK
	 ++BJ/RWJralEh18djfo1BdhxftTQ/e/WZV+Xo5OB5sytStMEv4eH6MQga03db1dPadDHB
	 L4fNFM+woSCCzYn9yvQ71iKj6M5l232Lg6oBi/0ttzFvwWpqNcM9xrOrXV56b7MZdxhBR
	 8NwK77cJo4Wb6UMvu96K+i4Ibdt7WzVLhKn6XeZtGDxIwSi8UHGRuBVhM8hVgvI5UjXIn
	 3U5t6NxltamrpCIfsk+xyETEdUsrlf9Yu8nf3AgYREXXqsoHVaI4e/Iqzm+4xJaMWcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=QaicfvQO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F132E606A31F
	for <virtualization@lists.linux.dev>; Sat,  5 Dec 2026 20:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F132E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=QaicfvQO
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-843cf077f10so3116288a34.1
        for <virtualization@lists.linux.dev>; Sat, 05 Dec 2026 12:17:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796501863; cv=none;
        d=google.com; s=arc-20260327;
        b=PFVKklTGn3M1aYPkEkABYIJeCSy69YZXo6tiKxAVkIVue9PaM4iSpja2ANYRL9WZhi
         ncBCw2Hsa2bBQIYo+3KeopVGwvlDnnW9VDOTcp5MNT8Re2FH1KaNG4Mikvd1iez1P5r4
         g3djHKw14YIBUBXHjzsdBfhK5+DAjS7mNZ+nPwapXHJzQWJZmQu8RKDCsx58k1MXJ7er
         ctQ4nW0/e1ID+N6DXJ99DWpdKEJvnePxjvUB/lamgL4xYjNOEq6RGm/3sMAB/QAm27V6
         xlvfjArSpQK+jungVBJf8aj/f2Xk3t48aYVc9XcAzG8RTAp2PcUqC4yW+urbm2GZRseG
         LxJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=YzpgHPFhnbCs4X5mqkwj8OJuB3YKkRRmErcOpmoSguo=;
        fh=o1cVBF+ypGoGESTaVC1oKQnghGmDQ8fhbOiF/QYSabs=;
        b=d3TfN+3LRFNKgbIPc7IcL0+b3/Q4yMh73yK4ASoGvFuJXYmT7m5Mo0pDxCRK6kTqp4
         1XY4oAu53uahdLxu/hkkPi1kPd93Y8b38MhFW4MP9Zvzd7CaAP+9iplZHn+0R89DEGC8
         +roY1mHd3x9FpzHXL2Lhta/etOYR63TckGiduCd0UleP057KarH3zJRbpm8PgBg+zF48
         VEtlRQMPU80Vu5I2z/S7o7CbzBMonPm/WcGQyj2TUljhBUHiZe+5O2ZnS8d3zl0xRR2X
         DzHUTDm/V8h3aoPTeUOXlXBGP1TXZ9QjzzK7L16xSwlByIUlU8TvK0xKdgnjuv2y/3Xf
         kthg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796501863; x=1797106663; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YzpgHPFhnbCs4X5mqkwj8OJuB3YKkRRmErcOpmoSguo=;
        b=QaicfvQOv0XR/NW50b5b/VddXNmbMB60pahS8IHRI+3xSD61HSlVx3Bdww8DFWNu6/
         LSNTNjXdYk0J4kZKvYauIGKMNpk+zstXI7osXyGphxglr4Lx66ZshQDeIS6Wt14N/Va1
         JrIa6byRWRfH2AUSRRMaU7KxAywqidA//F7nfJpUJ1DRMp2AS2/42STfD+VF/wX4bUJl
         sbypPRHRaTGil+GNJnpZ1cpTdQuxyUacH7jbmWH/RaYISBSdOAWx5vgh+iAvBLLyoTM3
         5DuAbH46MbvzjdHv94D+mNoRUkKOGKaig7/tHyq8rmI4M7mLbYQkm4B2I3RlqStlr2Gy
         NxZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796501863; x=1797106663;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YzpgHPFhnbCs4X5mqkwj8OJuB3YKkRRmErcOpmoSguo=;
        b=RwvXGr4HOSAIm8IYsYKz4Sd4R7R+JW+3rCzPCHBC4TwJa03DLsSXW2mHdOd78s8Uwg
         KMHBbbCmwkTbW+cPiNGDrean4IFB4pg+yU6WYDdK6vedpO1erec7gvTLAipFKHx52e1o
         eW/smSM2zLUNoVLVdb2Mj2mVRv/hehpNiVdOzwyJIuaFDzmfKf+Wg9KGAwRehM4E46Yx
         P0wJqAZQ4Pnzlkhio0URcj74MX0KgfbzyhOJ7MEzT0gU5ivb78+wwD4HLZl0rT+THf2h
         u92z8A6BNS7iLMt1Zw/NsjXTjowrSQyXmZluO3dUwiCxRJfzDvy2DD9A4ZYekk1JCUBS
         Zyag==
X-Forwarded-Encrypted: i=1; AL+hErFrl2e3lHb5WfBSdbYaUY2GiYUD88qgKPudxlp3aNi32yMjKnF2E1nJzCVX69Alnts+tOzsUBg7HvWsGSZJlA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/V0UkF1TtmeC+x0r8kymoo6Bq89W7sT3KvYT+8F9jngyEcHYG7
	ldyH6QFqSF2GXcRnIuHOxupmly/w6N8Y3DGlukI33KjNqfncB9QALnE3N+J/flNqfS2A8raG7SK
	PdY2l/XLh5RDs46lPLeG9DXp5hBbKM26OCS5BgLbXG0k=
X-Gm-Gg: AZFdTZcqNJ3rzBoHvvo2liWy7Jo8oL+VTGsn2xKknImtvChWeUK+ibrc0La0Ch+qcaz
	B+7W62P/qVTi5BkLYTSmX43MNctJBS8NgTPBUQ0K+8t9C6/i2W7dsiJGegQkOHi0C4A95YTo+q1
	rQixKgJRDevRF2w2eanl58s1MrXtKm6T50dSz1d4VVTrVxinAM82FZlss3Z4lyf/B+AsKYE/VxA
	DQezW9FtsNU7kOorFwFdZRUTCAGXd+R0WWeNGa7xJGR8BWY2Ot3j6qGRvpdvWaLFLIyqIuKZo4P
	DtrqILrJ1NTAYhK/ldY9onrFP5Qr0MxfmkvRGBtbm5J/K1ibX+TIh/tZTkg86un/iQqg6sZCcTc
	q6flSEtWMu8UENTpmfgfFyhjEpTB/fFp6oi2XL3GBn9ps12enYI223+b1QQkVbSFN7goCLqrujv
	mUBwcIhlojJboCKs65U8K/bluMu1dYqesOeidghRdpf2Q6O4kfbQ+c
X-Received: by 2002:a05:6820:169e:b0:71b:bfdb:92e8 with SMTP id
 006d021491bc7-71bf207195dmr4623001eaf.20.1796501862890; Sat, 05 Dec 2026
 12:17:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 5 Dec 2026 12:17:42 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 5 Dec 2026 12:16:00 -0800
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
 Sat, 5 Dec 2026 12:15:53 -0800
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
In-Reply-To: <179648865425.3146.7234122413294045831@kernel.org>
References: <CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com>
 <179648865425.3146.7234122413294045831@kernel.org>
Date: Sat, 5 Dec 2026 12:17:42 -0800
X-Gm-Features: Aa3M54rUi-bBl1E60k1rkSAeF9Amg1EResYOg-eWDmBHse4fWwmxlc3rji1kTDQ
Message-ID: <CAN2NGG6mpeJrOi3ZE3KTtR0dwecUAw0O6kKAbYiDnCz_EpDc0Q@mail.gmail.com>
Subject: Re: [PATCH net] vsock: avoid narrowing the receive queue length to int
To: netdev-bot+sashiko@kernel.org
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	arseny.krasnov@kaspersky.com
Content-Type: text/plain; charset="UTF-8"

> Would a similar clamp fit the SIOCINQ case?

Good catch. Yes, SIOCINQ writes the byte count to an int, so clamping to
INT_MAX makes sense there. Agreed that it belongs in a separate patch.
