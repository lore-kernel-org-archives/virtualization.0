Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798836138;
	b=qqt6mjH2+Jqvyntj55s1lB2dmIrehULhnWnrHwp9ERmSKjsHXnN1xLCMUThjgCFIbs81
	 CrhcMIUN0VuXumlkrdLCFqTopUoqrTWWFVdlJG2PuVUQzUeQMBuAubaboVZ7GEZjxpKFr
	 SGvNHk/oZNRXMWgmpGPFtTizIkFgVbLYp/jSrMyW/AA/xvA2zT73aeL2OspKvTfXcPcld
	 BV5A+AMWlYhhvPak85LsZTczZEExZtnHg504XG4bvueB3LH0pZqCBuEHON8HGdVpgc9MY
	 ESIqiz1NvI1ch7Zt1lTojuaH7Ur07IqePlzeBZB8G7Q20M49bt08/f7DeV23l5skUjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
	b=kysGUCZhBlaQL7LIMFn+fpn1M5CXT5pgrHAukE0aAYOQIWl+ZLhlmQkWEKeKaUeomS3g
	 xroArD+vWV3CUl7CqLJMUL5PkPqAvlgSxQwm3Yh0UuLDfipGUJmIV0k3KwA+Wzm9xoCPM
	 Gk7J545aaEkPkeaIiS3CJlSFqfEEncTTE8VKUDe0umaRmgAOz/5eQoK0cXH0Ka0bYEQW4
	 rJtgPaSCvFf1j/Mz16VLw0BExPxptTB1IRy2R6gc+Q4EKW8DAPKR9J8SFS2adu/7yXhMq
	 YCFc8nh4ptxtAd+MimjewRZw2RPljW5WlXxGhARIbc7DXER2LmMq//bWap9ClzemIYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B/V/zHJQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F616606A31F
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 20:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F616606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B/V/zHJQ
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-560910df2e6so83419011cf.2
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 12:42:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798836137; cv=none;
        d=google.com; s=arc-20260327;
        b=byZdFI2pvSnprQ2Kynp17GD/x18WgKHtV3tJVIwJVzb+5C5V/IK/jxstO4UamRIEeZ
         PxCrJo55rWTjxOlXc7nZnyUV2bsX8dxHCLfaTrinoqzTyxgP0wsvLXpOISoTjB9mCJ5w
         lxhf3NqmHn3Fs1iVS0Tyjs+rN6v7bZib1zn5ScYEcec1RnCTJjEuLSCcMMrRdYXOvC2p
         Lyp1ZNHpZar4u4uOUomk42qyLSni2OGdUobs9SmA4qC0T0QxUeI2x/YU5VS/XPJrR3MJ
         rbMrLmLifk/lf7wkvZfxqcRgz5kyDyVBDFph23Yv3XVkeYp0UmljKX1C0slx8Jx+rQot
         e9Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
        fh=AdwDnNu4zFJsdmCb9OqmDCQfbR4Epa/bHbVAR5eyN2k=;
        b=aO/Y+uDyWviZ2KWqfQDiy4E7tBiJo44QN5Icz0RmrC86MZXbQ2fNcW0IdFXNHAJRDt
         q4JYSeVMkNIOh3Z3LFujgd3GWvs9kgPnamsKEiVvKySnM99MfX7BqXxjVLQrDM04jRAr
         4aNOT6Wc3jx7fxTJ5PiszwnIEpvqXHIC2p/8Wu5neSdfkSvJlZ80cGr2xnlFOSDdWiXu
         Ympx5OnFWllmKpY++ioWDTjrGKnDVF0rkahiKDTKnwKinLEuM7fPzi2NleIZuXnyNV32
         gQT9wDHs6n+zDC7G2D7gDoN6aE4LM8hWIly9Pi7IsMGvlzJ8kNgNOBbgBQdIhXbOHRXs
         E2vQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798836137; x=1799440937; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
        b=B/V/zHJQXGzcpRq5UGXQ8tgqsFD86dV+yyl9r8lxTirpWV6dRctPpEwaZzDTBeL3xn
         YJfDTT+5fv3+eHeQ02xctw2oD/b//ZxgNRjiFQi+4TP5SfV4FAdfc5AlMsWxkPhZjItM
         dbLBtBAaQGLvRkn2ouuVXtf5H9FamVeFOtx6xqoLCz0zJvqmlcUMXaMXZpVfm0IKogHz
         4zU4ioB5TBHWAaNhnz6VU/UfIc29wiYNim9pXlS87qfZa+toPbgfFE6YRYdyoJKSAQYh
         z4zfk/icjEuHMNXjmPp9IgG1kAs+wLb5ofg8GedcOSZfcF3yRQJvBJi5rGgtr9qmVyv2
         AJIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798836137; x=1799440937;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
        b=ebwpxoyM+jMhpriBBVfOJ13dt7m/DCIrfOcvZs2dok40DC3jkS/cgBDBCSVRIPw0O8
         J1usDsbdXt1Wp9m9zmw39zo75OqipiQahanEb03Kd9jCFGgoalagU1pHtoE4HX9f83Dn
         0Cl2JOPyVKrRw6f6vj6/pjG7kz3RDZ9y/FNs4Q4vGSh4rC8v5ccWP2DlA1FHM7l6198I
         Dpx+4m7pWx78qxVXlZm1Ez8qoNeH9gyxa56U8NuwIYo4OaHWASfM3mJSlKftSRySGmzi
         1XLRs9SKENlKWnMkd0B7mIplHNq/3Whgc8Egr6ORxwthgyNCz+i91qUu5LWEur9GMt/+
         jNvQ==
X-Gm-Message-State: AB4q+uEzi9B0P7EKklX+Q+nAS1GoQ/N88ggVoZlcaOcwIv8Qix/4yGOw
	ugTKnxgDAHxNXb9Lo0mckGIKB08m1ai7JMX+G0Hfq7+kzS+aOUT72qDhUxQl5NSp3vnoMlmzl+D
	S/xYY6FHuH/vM77Nv4rJ+CJNJGqqjdgI=
X-Gm-Gg: AZFdTZfEApqxUXuIPJpjOhQkN3HUND680IyMbq4/vOw5+h7yFwSz1w7dKCNNXZOkKXw
	rBAk4esCqi+d3Ip3YiL8R2DTZnl8Tzv7D0E90zeQLt+3hhxM7hm+3R9XGCQn+5CfsLRUmr4AbgV
	bx6209KTSvDW2EvtrQeisg0TWM2rS3UI/4rpLc4JJVgNE+2NLNeayAGyhPQ6qdMj3VdSwetxB7w
	+2pqPSdwZovHdnLeFF+Df1VlveOwu9KlVUqWn9nOLwOcfH0R9W7cYI1yCFMn40uiHl40a0e0r31
	ivcELLrwWCY4M6DWV5KN7UMazfk0OYzD4vEmZWrLMp3PmXzQ/A9Kk063ywTOWL78qANMvM0HkYT
	AEW/G4MKCFiBZfy4jYqk8uvosechRYlpluQ+Xeb8ye4nVWNZP46UF0KQiaQE=
X-Received: by 2002:ac8:5716:0:b0:560:2320:8ab2 with SMTP id
 d75a77b69052e-5608f3d4b67mr541338741cf.1.1798836137416; Fri, 01 Jan 2027
 12:42:17 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261231193341.8077-1-gargarnav2007@gmail.com> <sashiko-outbox-294977@kernel.org>
In-Reply-To: <sashiko-outbox-294977@kernel.org>
From: Arnav Garg <gargarnav2007@gmail.com>
Date: Sat, 2 Jan 2027 02:12:06 +0530
X-Gm-Features: Aa3M54qSmdob-UKdHXi6VshjcG0MVqqFpptfi2Q1vBLDMH0id6qsFXsBBXeCpe4
Message-ID: <CADNP_kr1nAW-jTTQKS_x2jnGiLKMrCC0iYh7NwxT+xeNKy=pmA@mail.gmail.com>
Subject: Re: [PATCH net v2] vsock: drop the transport of a failed connect() in listen()
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev, linux-hyperv@vger.kernel.org, 
	"Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>, netdev@vger.kernel.org, 
	sgarzare@osdev.it, bobbyeshleman@meta.com, Michal Luczaj <mhal@rbox.co>
Content-Type: text/plain; charset="UTF-8"

> Should vsock_deassign_transport(vsk) be called after the vsock_addr_bound()
> check so that a failing listen() does not tear down vsk->transport?

True, but I think it's harmless. An unbound socket only loses the
transport left over from the failed connect(), and the next connect()
assigns one again.

Moving it below the check would fix the bug just as well, since an unbound
socket never gets to TCP_LISTEN. I don't mind either way. Stefano, Michal,
do you want a v3 for that?

Thanks,
Arnav
