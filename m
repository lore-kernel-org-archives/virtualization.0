Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330961;
	b=ArCRYsXvvsshntXj8rnGKs+V0IN0c4jsvYuzB/j7po4YR/8tnM3WUc61ivjyKNvOYlaj
	 3xN0eCWm4PP0+TXrRJ3LoiIjrizO9zl/viyKHRx9idqN1VmTaZWDS/F/Ke1+FrjBoA9Qp
	 xO/zEZXr9t33q2Y/7ml1hTfu3cEDHwnLXUXWknDRfNs5GQ0yALjNFylL5R3IcHRBJhz2J
	 Sx8nY4ai1hDSzCsyQLtF6dXV5UG/eYxCcZ6+xX4qcIfQKRnDMJRITJTu/sF5yVr3s3ENY
	 btI8FRm0lovuhcZn/D1uPYLgZB5BtffJR9BiMIAh9HIyZflrtHeJgk45Z2t9AlxVjRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330961;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qKHOvbmtUCwSlGHYOOlkNDvzo7Y7IoK4p5NlfHPYJGM=;
	b=O9Or9238fmkd1uofJAP3w4lFscL1QpyowRDXlvROczzPB//AtghmrUNbVD8IFsoFDoiC
	 6wRSKsG5ELvO1+Zl+fvLui5XUj82V+/3ABF0A9Flv1nRWTqHOaFAFmaxKCNaomAuFFCc/
	 BgMz7WmBGFlFcb6chmVQpu2eF/sOBrS9faUFp0suRirpULCIJmKIp9mkReI+JNM4qTc2t
	 gBF2+0YXpsMzPc/DC+vu0mfVyaQQ/wqMMTtZttrpP/7BRFsjfoJWrywjIktzD5BfY77zK
	 3+nePhd1jpzZAxhFl0ruOOkJY3z8atxKhKP7PF79H293fEKkWUJA2gQ3oAkqd1ASMtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9gha3hZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDB3606A322;
	Thu,  3 Dec 2026 20:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9gha3hZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24D361F000C2;
	Thu,  3 Dec 2026 20:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796330961;
	bh=qKHOvbmtUCwSlGHYOOlkNDvzo7Y7IoK4p5NlfHPYJGM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=f9gha3hZyuqHmZ5UZs21SWHmEOYxZi/RAFkrfrSuylOBez+GhMzCqYZCpo1Vlen42
	 sQ3hrIKDCrbdALWFBOKgUbtz0PoiubUx0Hi2smIdSl0y1jRDVPxShOjaR+G0i9ACaN
	 CjGh7KK0oWRRiPWwGXROTsMOIevh4vifcxrpSBPGLaduwZgGF96PeDPxObvUh41aRI
	 Xt0b5KLPb2MJbYjwMXznUMnpnvlWjZpZdUfpMZnNB+rJfCN4wket2OVoHIiv4FzFfZ
	 1Z3+yMgf3GVUC8X2vJZNaD8aKOdqnWjzv65HrLk05Sb+R71dkSlpBxqdgKBfEXyGNu
	 CWuRJpI0oJgBg==
From: Mark Brown <broonie@kernel.org>
To: Francesco Valla <francesco@valla.it>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261129-spi-virtio-restore-fix-v1-1-97e99be95d24@valla.it>
References: <20261129-spi-virtio-restore-fix-v1-1-97e99be95d24@valla.it>
Subject: Re: [PATCH] spi: virtio: move freeze/restore callbacks to
 virtio_driver
Message-Id: <179631899817.72655.5244331220920909747.b4-ty@b4>
Date: Thu, 03 Dec 2026 17:29:58 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1135; i=broonie@kernel.org;
 h=from:subject:message-id; bh=zdoIEHSPVvJYqOOJEQ9l55NG11hgW+Oik/L3vCMyrvo=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFr57VOLP+v8Ck7ieX7zxh1GR+tizWcKlGwYy0EvZrt
 lnLu6cf7ihlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEkpUZ/uls0Dy24FqAq+HB
 uF2CJ37mvVI/XSPT88OD4ymvVoruak+Gv5IHZQ8HCdTNWpwkbjxx/cRjhb8DdTbxOvwP+qZw3O7
 nVQYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 29 Nov 2026 21:22:06 +0100, Francesco Valla wrote:
> spi: virtio: move freeze/restore callbacks to virtio_driver

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: virtio: move freeze/restore callbacks to virtio_driver
      https://git.kernel.org/broonie/spi/c/e8d72fa7728f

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

