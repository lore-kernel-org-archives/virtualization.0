Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105736;
	b=lpi3ukQYTvrbkOIqkqfspiAck1p8jJZ+rHTGcMVJIBI/0lCwlwsLWwlPL6/jHfYWmjoW
	 hu6SL1hvCCx7wb2x7NVZzhigkW0F0s9m/c/ntwNTKA5Et9KDSiNiHvIPhBhAJYnZecSND
	 h37EHIFLfIR4wmSSfbyPig5q8igwnMuS3yrtqNdOyIRGNpQlszKcTfoB2yhZKAqnhKwMr
	 bDCAczDZ613vrsy4VTNt6NVq0Kb5Gv9z4yNrcba7LZ4FqTNRM43Saqf45hIPZbIHf8gWH
	 Ks+4SGK8CVl/4SuaY1CtkMxWst+MjDdfAJDXrmzaIS12aXLHyK5A/FB3fbtAqvW6mjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105736;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SrRHtkdLaJiXbPH3NHvyH1ClIBgky1wdDuNGXLtfijQ=;
	b=lf0ay7Vn1vkZYoVazt4vgClOeln6of4zKOHC6QojNKpMN6sLIuSIO3fn9wwBUWF6vs+n
	 Z4G0ftz4unJsDniIo8UapZaNgvgbeFXEOnXrsF1cCSmhI9DlZUbzYRDdg2282pa+avzBf
	 +IOLSsahyi1wSeBR+7vvMl7Oe7qoT3cWEpGzgQOJyQvmOLSL5jDNcuK9sQ8xCVGVD3Ee+
	 yiD7FH0FiEBqv/LR5R4a9sFEaAHkBmx8kSTUNKhi7lSYjLtPAyfYe7E1vRO542MbiNCAB
	 VC+crR+HcujPaxAJuYOnSxF6RZ1/mt7dLF6EHGlYHTOm8GC3C95dd+6BgiFcR5Zsc1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOM5CUIL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BADB606A32E;
	Sat, 12 Dec 2026 20:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOM5CUIL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ECD01F01565;
	Sat, 12 Dec 2026 20:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105735;
	bh=SrRHtkdLaJiXbPH3NHvyH1ClIBgky1wdDuNGXLtfijQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NOM5CUILXTwLnVcw+dGJ1Zk4iAjM8T2i3nBb4mwQ3mWfAvM+EU85DziqxAlh+4oqt
	 USDw1/axXcXb5SsEBnzfjs+VkF/+2EQFuVpP8ZoA/PvV9679iaBwF92GCzui4Oep+S
	 yScm/zS2pMC0neriRcfM43sH+BEL3cQ05GAtlZg4lDPItWvRUPQnvN5fbuIP2qsEn0
	 z3kCyDo3z3fUmvAskWeIhYCtdT6Lv0dYhEkWAAFN3Rvzpnb4oK4f0PeXtWsbcu0bze
	 AyRsafnfA4eTJ5NDYJXLtaewtLjDSl15AD4v8xcz3wkWqd/qB6McdxQxt/w/9thJ45
	 /vOTqEqAaL1jQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Jia Jia <physicalmtea@gmail.com>,
	mst@redhat.com,
	Jason Wang <jasowang@redhat.com>,
	virtualization@lists.linux.dev,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] vduse: validate virtqueue alignment
Date: Sat, 12 Dec 2026 15:01:49 -0500
Message-ID: <2026-12-12-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-vduse-61-v1-1-7512e82ca665@certik.com>
References: <20261212-vduse-61-v1-1-7512e82ca665@certik.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> [PATCH 6.1.y] vduse: validate virtqueue alignment
>
> commit fa2c25b4add57888acfa89e398389e267bff3dcf upstream.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
