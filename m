Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376043;
	b=SWPKW4hR+Kp2Z8plTShNrKuGFC6o91DKASH6Sp09hKcASbBbZOqJ5tcivOrUHMSPTVXD
	 uV/kYd4xBHJvQM9+therdOiv4mR+xOVirL7Oby89q+dYhvWO/HG1AwbNWCTH0tnkSwUk9
	 FK+H1qLGiew7kqTa+EtkJbiyptjS6QjDRBRgbXqWP7m2rgzWvmJ5IyzjPYbkVon30/luv
	 /0AawbQcW6zyqs7Pr087GNVe0ItE+DyGIDWDoMqUCOLBk9XbiUquNdMn5vh35YOufN7Qr
	 UdzS8aNlluByTZltU+xoUbeaYoWptAiiKw4sMiTyq1ab4H4BcULvSjVs1MPBZs5GRsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376043;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SD+YVdL9nhXqS1g0NcgfctgAuuOIMAha0OO9coOle3Q=;
	b=a+5GWQgYBHI+enuWfhEMPTsC8eO13DcJ7HI4y9m2hGxdKX9+OA5nJNqGV6ykjcTT5pLM
	 Bn0Yow53HHfbJdyEh7Jr8eL/bmeu3Cs8LX4Mra0Bde8HX8jTrMY689GOMyPCf81BU5yZB
	 gbxE/LpyFqci2B+II9NJaA7LzA9mX/Dg1qf/k8Rgb/BzQlmV1BZ9bx2t57+Ti8WoUvN15
	 GzJiwOYA+kW6m0BWS6H3PWovviS/rjBTqrsWTIqNJWENkbr76AXKaBGslUyRPeM8+Hclk
	 EZg6+IjeqpzREXQjE77XYlu/WdY0NHvjATHT9W5eiy186BbIlvDKH3HzFyXLIThrBmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NT/JEDCQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998F5606A31D;
	Tue, 15 Dec 2026 23:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT/JEDCQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 345B01F00936;
	Tue, 15 Dec 2026 23:07:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376043;
	bh=SD+YVdL9nhXqS1g0NcgfctgAuuOIMAha0OO9coOle3Q=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NT/JEDCQkR0kyEgwhyJpn+PAZ5dN48oD21/ScumlRx61ZLmTNCsBA8Rm9wPGfLIYA
	 8aIA5l5dXXvDyz3OH53u4lO6jmD5+1jEsM8Gyn9YNnus268nc7rSN6G8uyBy+ABC6e
	 +OdpqtsK9K0gj9ndHK8TZhKvZayHRriuHM557sevlHbxvw713Aono/U7OLJrSngYW9
	 lwIWBpas8t3laftWzWSF1p9qhKj7Q7NN5xGPjmT+5TP7+BEaok7KnsThEh+JmLLptK
	 PQ/DhVIrzpzuJ48cSyyxEFAs6DmEyrf7ZRGKniNQosxaMxjcf6ljZAeCCc4GHutbQB
	 j6gFjMGDwa7LA==
From: Mark Brown <broonie@kernel.org>
To: Francesco Valla <francesco@valla.it>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
Subject: Re: [PATCH v2 0/9] spi: virtio: cleanup and small reworks
Message-Id: <179733670204.5619.17345473751852781087.b4-ty@b4>
Date: Tue, 15 Dec 2026 12:11:42 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2295; i=broonie@kernel.org;
 h=from:subject:message-id; bh=WPm9jSdUKMWpO7qpr0r+Sz+EzuuSsLnpn+yp32rPVXE=;
 b=kA0DAAoWL+9zsLPQOIkByyZiAGshyCiifnzq5yZneQbPjXhO8nmUM4kw7YDtXt1FwUhM9KG6V
 Yh1BAAWCgAdFiEEXmoL6X9066wOwaGGL+9zsLPQOIkFAmshyCgACgkQL+9zsLPQOImGpwEA8kwC
 iv/OYpYHdx82qM/lzaS4E2qdUTbC5cA4CiqXFeQBAJKYr8jkgUwtkf5nk+MxZTpmgjd3JSdXaLQ
 kWtzA/+oF
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 12 Dec 2026 00:33:58 +0100, Francesco Valla wrote:
> spi: virtio: cleanup and small reworks
> 
> Hello,
> 
> the series contains scattered cleanups and small reworks for the
> spi-virtio driver. Except for the error messages harmonization,
> there should be no visible functional change from the outside, as it
> focuses on removal of unnecessary or redundant parts, simple rework
> and reordering.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/9] spi: virtio: rework transfer setup
      https://git.kernel.org/broonie/spi/c/18433b3024db
[2/9] spi: virtio: mark virtio_device_id array as const
      https://git.kernel.org/broonie/spi/c/ac0d6fdb66bf
[3/9] spi: virtio: cleanup includes
      https://git.kernel.org/broonie/spi/c/2bade0a9c429
[4/9] spi: virtio: drop redundant buffer pointers
      https://git.kernel.org/broonie/spi/c/3fc24f09d9c8
[5/9] spi: virtio: convert to cread_le accessors
      https://git.kernel.org/broonie/spi/c/c75119b4594e
[6/9] spi: virtio: simplify transfer_one return path
      https://git.kernel.org/broonie/spi/c/574423040e66
[7/9] spi: virtio: use variable instead of type for sizeof()
      https://git.kernel.org/broonie/spi/c/79937d77fe4d
[8/9] spi: virtio: harmonize freeze/restore error messages
      https://git.kernel.org/broonie/spi/c/86f706e4b5a6
[9/9] spi: virtio: rework private data management
      https://git.kernel.org/broonie/spi/c/560371499e96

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

