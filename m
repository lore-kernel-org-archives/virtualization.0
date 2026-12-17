Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466520;
	b=PrM9QtPajLAf9qYwxxnYyBGNl/QY9k6/ycreOLP8IcQKQjnVbJ7M+WG5ocR55dHp3sZd
	 5k+j38LmOka7FcQACsGJKr/OPhShtYj1cTdvBCC0S5gyygKr5lx0t8PE7LdwfWcnvLmVJ
	 PxUQ6LysNE8/1legDNeN1pJXvj2oDbjb76cl7/XsISkuIBsVFMQPUzTiHWw1MYXVeSdF8
	 +SPwI9PgTazLaz5rF8gh8bqxLaU1kmvij/PHaWQOMyzt0HwDSKJdJd3xXvRtpm17fH8G3
	 aNjUzFVoLlMUmJ2ewvYYhl6FHXH59PPnal39dUj6wocNUzQBFioIqlTYicp2HSaFo/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IHI0hRu2R+ukS+IpvEhLV7XaXfvWRPFB2m6SOK4SlNw=;
	b=3AuaPiAsQ26QMSWV9090SnQfd62ZlB3V/x/jk75gq7WzMpgput60yHMp+5abHVCgRkwD
	 npFwXDFGUNu3bUDkHgVpP5vpEIw+Iall06/M1wlVj9xki1gr9zo3rLrWajcqpYFDs4+Y1
	 mrtH4PpOeGLhe/AclygrDyM7RSPtlkvolbKEzS2vYSsPGGhhqUoc0hMMp8LqsIceaNIBy
	 JOIc9UL9uVFLSA4IDzVULhQjxHRnqEqRVS45H3MDBe7HoFfHePyUXH7n7uayejVnDztP4
	 MR/MaGZ7T5kTrokWocifSCObKwx0skmu6nsbKBgDyi3FHySdwFIVSosQJ8bcRJ1wubA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=Ijw3vcYj;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11A5606A32C
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 00:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F11A5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=Ijw3vcYj
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-170135e43c7so109453c88.0
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797466519; x=1798071319; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IHI0hRu2R+ukS+IpvEhLV7XaXfvWRPFB2m6SOK4SlNw=;
        b=Ijw3vcYjdd6VJv/6oJImmw4LsjUW4w3FthfFEnXBVcwMGg7k8XfR3U1LJNc5/sao7E
         hUlDisJLvtrRlq14NMHNc3qyvhp2AY/By9qEZ1FvFYSvkhrwN/C5pBDvtKcQv45Ozv0B
         7EculzISHmRiLFH6LBF+g6rFFctWU9bqFWA2er0xLONjz0R2LZrIziKLtNXzTH8PTvZV
         dM+MbRCQBmfQAzKZLYs9ELC0daK48H4nr4+isE1GF1qGKGhfw/bPEqvX91t17k+E8XTy
         maYVLdMpeVgZXE5z93RlVhV35eMuTSCMZHvUriOTebz8AxhYGukCcRzxzF6CCFw6wntW
         EPcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466519; x=1798071319;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IHI0hRu2R+ukS+IpvEhLV7XaXfvWRPFB2m6SOK4SlNw=;
        b=vtuVPJHw9LoOyTZ/lwMKhXPBZxsLIm44OismlKCA3QKAybYfpXKwkB0/OCdr55YcQV
         GWhsE7McxoHyN9ttwvBoOab5k9gf5m0UE6ka7s+bsVJgcY5eaN80SXexEV38IdL6z9DV
         k19MRz2sGfDaTiLeAl02ymh4Ymzwm4taQllSTg+dAYHzpJ9lmjimwlj908u3Ju3ZzdrT
         yHhFcgX7rcBZj1xvcPlO/dLvya7BQZA4bdpeZyXhkWqEMtBi0yNFrS9yLgymvI2t4NG3
         zIdIS7W8t6nhUI5RMKm3ge+bXkhkBhawpUEr6nn7B+USi6qWK4yw4RDCMAomwx9xG8OU
         /Neg==
X-Forwarded-Encrypted: i=1; AL+hErHxq2SUz+4bztShhCrvONyFiQKiKdwTqubwqAHb/YUT4t6zcY3XSdGNOoPB07ERGtRMRotWuP/khD7XFs29OQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHqF6mLFjz2wFTiktHrKiSq1vED028yJrshM8EaNr0zbO8edTy/
	dbeislme/HNjUJDSTDjopHu9VB3mkMjAMs3ztNU8DYZxHUcQxCFBcAI+CtTZjFsWhrdK
X-Gm-Gg: AZFdTZeU1eVefksIkr11LKFIFL8o5ghF1n7UgPf1u+YlivJ/vwaOM2zmpYYTSwCd6Nz
	95EsmizGtQdoahHCZCjcRbl1GjrWe89gEmG8pXEQWh6mSQTmSrzM+PnegOKAdMM0hZZ/8p7t8dM
	Uwa5XcBVWQVOr5/uX1F/X/1a62AtD7EIKAmP8A4kDbna4yRQcf6YV7ZSSbBqWtbqkPukKEiyVEc
	ZlFLZqrdUXScbo545lXmn2GZYxwqKrOmXW/aoQsguETjqN/LTsWi+01c6U/nmpzMPn16BakpRt7
	WatNK7ihGfNvAZppdMZ7iG72WTM3XqYROuJJf9y0e7X1VOO4r+d6TD0ZrqUiaPq5Inz3yaJA7sO
	rNgBpR5M9zaehg9cqRPdBDU0YQEYlN45FFaAKlN7qGNmggGdTjr/9Fp0xCVAL+42/KJun91qGzE
	/uCRFEN/Gfv4Y1xQOWf5/imlZrMAfVMTA0t3MZmzObuF05jg+AGajmCRpHYdTJu9fOAocDMwQZy
	d2eYVtJTP2WsXmowg2PkyzOEH0snXUNsGR2i8E29W5nO4s7Ka+JZdlLa9DNBsBQWuLRJMGPvyzE
	YwiZX0Pnotj9W3G9PNJeADlDf+mgnitAyy1xDtIVOsGo+Cf7uw39YHBFjjLNKdSME2tT+YunVkD
	uON5db5mYvRLTvo5yqRS2nY36ExWp7+f97LFNo+NyZnyz7tq6X2BSYSXeCAC1lLB/coxFvLLe5n
	aUr/3M8wGdmsmC5bkor3o3rwgsV17DWEbxFKVV43D6SskgO2mVXf+RYA==
X-Received: by 2002:a05:701a:6991:20b0:1ba:97e5:8d82 with SMTP id a92af1059eb24-1bc0c203f03mr13869c88.32.1797466518862;
        Wed, 16 Dec 2026 16:15:18 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm13819299c88.6.2026.12.16.16.15.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:15:18 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: netdev-bot+sashiko@kernel.org
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org,
 arseny.krasnov@kaspersky.com, yudai@ikotaslabs.com, satoki@ikotaslabs.com
Subject: Re: [PATCH net v2 3/3] vsock/test: add test for SOCK_STREAM queues
 over INT_MAX
Date: Thu, 17 Dec 2026 09:13:36 +0900
Message-ID: <179746641646.2669999.16371913499339851097@ikotaslabs.com>
In-Reply-To: <179745359507.3136.5255135093953582399@kernel.org>
References: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
 <20261215201143.1215653-4-ryosuke@ikotaslabs.com>
 <179745359507.3136.5255135093953582399@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

> Should PROGRESS also be sent during the SIOCINQ checkpoint and the tail
> phase?

I reproduced the v2 timeout with injected delays. Both the wait
and control writes use SIGALRM, so v3 checks for progress updates
after each batch and around the shutdown wait, and always sends one
before close. The server allows 20 seconds per line for this test
to cover a full 10-second wait plus the update interval. The same
delay tests passed.

> Is the peer_cid check needed, given that loopback_listener() already checks
> whether loopback is available?

No. v2 skipped the test for both documented peer CIDs. I removed
the check and made client loopback explicit in the test name and README.
The test passed with --peer-cid 1, 2 and 3 in one guest.

> Could the commit message describe this harness change, or could the change
> go in its own patch?

I updated the commit message to explain how the optional run callback
lets both sides report a skip after the NEXT barrier.

pw-bot: cr
