Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124181;
	b=NLhplPJ9aFG00AFJQubi4OaXsKJoKCA/szVkbYlEMjs8Gtay1aIMXeRbQFgtSEbekOid
	 SQpMg7jMNm7Qb+7QNrOGhJ0BQN6D1bqVtYX2sSls14xfnwmwvLDkXlmYO82nfkB7uLKzP
	 n+T5+gr4eCUb6s0d4THWEgSl6PYh4DdJGFYyBlhqXbhPTWNYjuu0tEYt1NPrmhWkQwUMQ
	 m5w5KRqDEZeA4f2Wk2eBkT5GNxwV/5hyiGyniFekN88k43ota+dpTGpAiGma2HxQ3r7pM
	 rkAFJdpPpy//b5V/D/BItyODZY3K6oak+T7ScMVSzChYmc12V5vTz5SIw139tdf3smA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124181;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9rF/M4qItVDrGqE+4BRL188TswBdtRUFbgxqDCMP89A=;
	b=ytYHPk9RngGlCmNNP0UUVYQPMOjN7qa5xmsUBPSjGOboocQYgdQqRQ0796fpcO7H7Lve
	 87jlYgc20bqpg5uMjV70gwxXUueqgbEsongfPR0+oHDSZdzjHCQ+rtapSZphsiTofwoCA
	 S7myfdNzoSCJwmkS1Ujax33FKdt4thOPq9e3UFD2omhGrT2J1stFnSWB0REUd0zIbOgx3
	 ytSG+Qpwmf7NHLIZ9OKkulaHyaoKCOFIDMIhsORuY7/NpH8rlXvJoYGq+P/g+rmYL5Szs
	 3RgOWVbq86e+vTaK3miw85+Ii19uYbvY8rrA5B7HBxrrdmI3N83cq9g7c8W2996e95w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeEyWMph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2928606A33C;
	Tue,  1 Dec 2026 11:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeEyWMph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57A901F000C1;
	Tue,  1 Dec 2026 11:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124181;
	bh=9rF/M4qItVDrGqE+4BRL188TswBdtRUFbgxqDCMP89A=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=HeEyWMphHtON86cYvs8ieffsH4jc2qpczUBy0y0hHMXy3zeJDZU77xbVJedVx+Sxf
	 x4SrJqIlXkYPA6Xvt9Nio7mjy4HKI5IRvBs2IVCbdM3DnirloRPvr8RB8pw1mPBAD8
	 duwpDhWqHKtyeHXZCHz2SGUHBeSuo0sBK/+KKyaYmZBhXpNj+iXvrr3niMoKcitGWp
	 170nCWVTN8PHuCf7BLpxAcOz+jtL+4xMs4rofjMyHmE79u0AImhI872xVML0pmGKUk
	 drwiX4N7GTlkcUeEUkVsigGAhLhRi3YFB54Y7L1R00KnCs0EbnmTxz1Sj74Pq+Kt7L
	 ameYGpvukGq5w==
From: Mark Brown <broonie@kernel.org>
To: Francesco Valla <francesco@valla.it>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261129-spi-virtio-modebits-fix-v1-1-0a406aff25f7@valla.it>
References: <20261129-spi-virtio-modebits-fix-v1-1-0a406aff25f7@valla.it>
Subject: Re: [PATCH] spi: virtio: fix mode bits propagation from device to
 driver
Message-Id: <179606644141.253439.10145787475513244437.b4-ty@b4>
Date: Mon, 30 Nov 2026 19:20:41 +0000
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1137; i=broonie@kernel.org;
 h=from:subject:message-id; bh=9TpBNAEc/kEhkMlyA7IV45LYYQuoLp6HJH2C7NM1S4A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL51gm93bB4jtNqmysPlN73KZWZJ0jIz7c74rDDyE/P/
 yjfyRS9jlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzkXjrDP7sdFrv9nx2ts33Z
 +HsL95KG2podAf/CtP5o7bFUjHt1eRYjw8SuFQ9kDmorbv/B1PB/Y/7Rr/9r6jKzDP5tEH3aeHO
 2JQcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 29 Nov 2026 21:32:16 +0100, Francesco Valla wrote:
> spi: virtio: fix mode bits propagation from device to driver

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.4

Thanks!

[1/1] spi: virtio: fix mode bits propagation from device to driver
      https://git.kernel.org/broonie/spi/c/4a55c15e6024

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

