Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443640;
	b=EaswHIuKF+hBV10w/Gmhhy7kxKz+sSIuRpVHVMwIJAy7E8XdUcm4j8PaoU9Z6fqqQnmL
	 XJfbNPgkcaDSTKulvxQeaAgPwTUm7QihFOwGqhOGHp9pg2WxxKwyd8PY8ruY2OlCNlTjO
	 G0u1fh12Dx21PsWl9OiGmIRKx4Esks5VVGiv3wTZMDd9RuhVwJpD3O2nyZ6xI8KBOaVls
	 Xv1YjXbJOJgyuHYXHCUOy72HTVIYh4qlZN6QDEnwA94yjnRqQUAdQudJ6vVtqKDr9EnJ7
	 VcttwYq7XCNsfymnerfBrKlZs6sRQDrA+mKqMXqfkqBN9OFxZ8X1u6i+05YNvMcdbow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=d8GdWY0m5hssNyfbMlqaUia66C/tS67JOsdflXz+Blg=;
	b=HEA8sWNy4GLXyGIkgYtBh8Rx0nSMA4yAeSUzdJu1w9zB+pd2BFDXcHYP6VeJWlRk0nDx
	 iiY2STHVIFSIthnIDmpsYf0FCui5YORNFoAdO2HA/a8YoXplixZA7AC7qSc5Rn0qCgZO+
	 /hdCMu30/4RUpWM2a4bltKph4iDcYNIMbFDK8yCMrGzv3NKvvUA6zngTj2OekK5+WCXig
	 NidX7xcges5TtrChGfuaXzKytciqZKK3iXSUvngaqlA6bjyNyLK3RlKbxmh1u0gsUWABE
	 KR7RYCvuhuMPwgdNcNzp3p0xzZq3j3DqUxyI29lomDXwsWdnrJ6HWpl/Pz2AMxUTlqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPgTjVcq;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D97606A329
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 17:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1D97606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPgTjVcq
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2578087eec.0
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 09:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797443639; x=1798048439; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d8GdWY0m5hssNyfbMlqaUia66C/tS67JOsdflXz+Blg=;
        b=FPgTjVcq41vThkaRXTizOBLj3uhdc7parCUmpr/GVSaOo7aPCOKCm4by0TWLnE4d3w
         4QOFU5dONmRN+96Pit50xqfUNBO5mlJLZfFGRZJ7Skn8/12Ob68EdE8ffySvoDkg33Cd
         7f0q98s35+MWh1Rx/q5sjycM0gJbsi38dw1ywKyOWAd3cBwmJroSDPNuJFh05axBWs5o
         OpTaVPZwUZPrncsOxMCYGEaCyiwoboJKM5Y0aSyfr2H3nnQTc81EkDbzXr0z/1BmgwZr
         EXpb3BwZjml2ZaiE4YIE880FE1zU0qNAvOA52r2J7//q9UBezfULrBLp9SYmjq2e3ayG
         Tg8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443639; x=1798048439;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d8GdWY0m5hssNyfbMlqaUia66C/tS67JOsdflXz+Blg=;
        b=LgW/XZfCI7N+2MRdbSwIdE6+v9pL/TLsyWqsybZK1w1p7g8W9gdAvekVqNmT2QzFTs
         i8eSXDnvuYpiqxxSlKPCt6p4+pHXNbeKwtpula+M4og7LpEUlssZseBgyK7/hQ2YBJSM
         Q5tucL/KAK0fZKc/KVqq3YxO7oQKzZZ/7KZ2I9opeXQLp8dRo1M3vOy1pkxlcRQd66qZ
         MIhNlhOrfZdtLw/ylMPgCovJ2KQ2YEANX3w4mG04j1nH72iuAZDwJ2bQKR7Qf1cCv07Q
         wmh/Rhq+1IPYO4uCX5neGcuDlojaVVlen/f2wn07oRAY/+dVyQptFjcoXYOPi9bkm3+m
         RbFA==
X-Forwarded-Encrypted: i=1; AL+hErG3N9QGH9wQ5EE/Sbq+7RLTcegHYfIBHoqo+HdajH6yrpnCjvB/bCjsjo/VvRktyFftg9GY+SKQXgU+z0LGHQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFCrIhsiqmxR0Bq6a9F9SlBBWi6kGnFmXizMrhgdPdSDPweqPHy
	LY6P2lmUuuB28r90T66QwA0OZAGDZMc5J6PDAjwH9hUxpv2dr0YQLjHJju0Ihdg88DQpwsh0Fva
	BcQ==
X-Received: from dyfi11.prod.google.com ([2002:a05:7300:238b:b0:38a:1dc9:156b])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2201:b0:38a:4b1b:1b3
 with SMTP id 5a478bee46e88-38a542fb013mr5353471eec.20.1797443638437; Wed, 16
 Dec 2026 09:53:58 -0800 (PST)
Date: Wed, 16 Dec 2026 17:53:56 +0000
In-Reply-To: <179742626857.3133.14554490153873412559@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <179742626857.3133.14554490153873412559@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261216175356.96733-1-elkin@google.com>
Subject: Re: [PATCH] can: virtio: clear vqs[] on error in virtio_can_find_vqs()
From: Elkin Cruz <elkin@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Vincent Mailhol <mailhol@kernel.org>, virtualization@lists.linux.dev, 
	linux-can@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, llvm@lists.linux.dev, 
	irogers@google.com, linux-kernel@vger.kernel.org, kuba@kernel.org, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-12-16, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] This patch stops the crash but leaves the device un-reset on
>   unbind after a failed resume.

Good catch Sashiko+Claude.

Sending a v2.

Thanks,
Elkin

pw-bot: cr
