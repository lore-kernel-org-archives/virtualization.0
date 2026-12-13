Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168192;
	b=C0E8D4haXgt6EpdWdYK6UBSx7Y9oYxGamqBTqbjlCGE3kKFwBdbaR7o+v/XymyPimXgO
	 xGxUy8lOr3NmwZnkaKiZN6MyS1tiK7OoTRXPNiSWVZOuxnzzt/j3CN4f7U7G6FZl+ss2U
	 8pH/IxGBTP2i0XlXWzXCcKfHkIMn21HGeEqEvFpPTeaClIXr3/ZH0pjsv8Km12HSa6r5y
	 myUfH5Z29/FyH6qvXyXzLPbCCUrf/kbkanTYz9TcQOMMOmnv7/ysioPsW8ySEKSK+Rp80
	 qI31Y3SpF4RFCGtL5hCCDB8k8p45VHWaUZyv/CNge45Xt+IxHtZbf/8/ITNK+ZZzZoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168192;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vUyDZcM0sK42vlMf0rKjglyLqTW5MvOcMDyZkEP/xso=;
	b=ZmVxXzUhphfDOZ4cSq7kX2SLFVHWijXx9Xp8GlTpg1p+Qr5ftV4JOAopJ2WoUBm3eE+z
	 QxYKJYUsCxlQsXF3e1jDzatwVZEqmvIzlk2hz7NZJE0jgKkA53aqEhttDC3FMAVE8in3A
	 iQ1Gy1E5yUgoBomeN9lRLN2lWlKX7uusYn9o/V6MKbcHavfCgLl9aBBsCzuKEDXsYOft0
	 uFVpi7ywS2GAw9SDgCoipLsp/fnxn1rc3GATHjgzGcSYYIOp3szWp4VQR6dCli3JihNVN
	 MsocZPCPg56vNKrEMik8F1oCzgSBXryLMf5MQ9IRbzLLgkRtl2y28RwCdHnsmxZ9Etw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Df3plT2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6B6606A31D;
	Sun, 13 Dec 2026 13:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Df3plT2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 912E21F01562;
	Sun, 13 Dec 2026 13:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168192;
	bh=vUyDZcM0sK42vlMf0rKjglyLqTW5MvOcMDyZkEP/xso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Df3plT2mpIovhm/gsjL0fpgNpcwpBBk0qwXqzwWdIzUjAQR5Ok32LHUtk0UzOrTW8
	 N0oKFsjRB89ha5R+AGWYkemuntKg4uXaj3rjVPgZgic5KwI+iV7A7NYssDtsj2pLfQ
	 8hp/l1Cyv/1eWRbokgDj6nBpv3g4a9YHS9REKopMmA3knfDUk4Xs5GQ+CmtvjeDPZK
	 eDm9t/piztl/8bzxdva7neZamU3b066hAOlfMU/uDXx1zASt5QbWcFvQOek/x+71bm
	 dMR36rK17fPfLywaE6jEqBl5l4yQkuE/lDKYi6Q25CqABkASpqIdMEZ8Q/muEWI8uV
	 lAJVK+VgGJ0mg==
From: Will Deacon <will@kernel.org>
To: Juergen Gross <jgross@suse.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Thorsten Blum <blum@kernel.org>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	virtualization@lists.linux.dev,
	x86@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND] arm64: paravirt: Mark steal_acc as __initdata
Date: Sun, 13 Dec 2026 13:22:35 +0000
Message-ID: <179711413515.3210660.17033175022576803815.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261112193513.2655-2-blum@kernel.org>
References: <20261112193513.2655-2-blum@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Thu, 12 Nov 2026 20:35:14 +0100, Thorsten Blum wrote:
> steal_acc is only written by parse_no_stealacc() and read by
> pv_time_init(), both of which are __init functions.
> 
> 

Applied to arm64 (for-next/misc), thanks!

[1/1] arm64: paravirt: Mark steal_acc as __initdata
      https://git.kernel.org/arm64/c/9b5774b0ac11

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
