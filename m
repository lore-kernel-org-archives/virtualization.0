Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032960;
	b=ycWJNMZrkH0fElDRGXS+Q8ygxALUbQQ0h2W0P99HNTVi2e1Y4TbNBI03JtKvOE2Hl6uk
	 AJLPOHr/VZ7a9X4NVN0/J6194V71cM8up54RcOvdzXsCjk9MM4pAN+HeP0xGhNxwy+Gg6
	 nmLc+PhqLItdFl2mIPb8bvjr+u3V3pCzPUULIcf8ArEEXot2KjAreHAkbCCZcjLmY0biI
	 qQB91is+WzbbOWM9CXtr+afWNInw0uvzAsjIsbfcewtqqmtm1R3S8FjR7mfFv+DS0gp0K
	 at+pwMbnfIzyp4NvyUl+lRzJksmfeeMbR/c13yWQ93rW0pwV9pDoffJuU0dx/z2bE/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032960;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/PZVAUibi4H4N6xMoFsYv0o+dAGCv5FjoOrf3nL2Lsk=;
	b=xaA98LLEqq+EF1xODd16tohLemTsJQo9JAhw9I5f3lRFlkpk8tVeY12B0S6pes84AhSC
	 P14TP3vnCt6n7S6TZYvbfzsHN9tnBdz0N3PYCWmVeJVIfCp3fSqV4Cc9ua4MuQbqKzael
	 VNk4nahualT7phdtcVugS9en8bwl5HEI8d+vEC6QHF+Nke/tPaCKSPvpJoM66qAB39Srb
	 bIOa+eQwoQFUc1ojZO6+E9oeB6ePG/7EZks2eXmezVIdRt/mZR+NvZt+C0j1/Tk+3aMDF
	 EeRX1xYdpntitRGDOCGE+uoQeB4oszw8aI2epz3w5qKQ2crshtQQ07tEwarmIQ+u8Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=da7rY54z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F79C606A31D
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 23:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=da7rY54z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D18361F01563;
	Fri, 11 Dec 2026 23:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032960;
	bh=/PZVAUibi4H4N6xMoFsYv0o+dAGCv5FjoOrf3nL2Lsk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=da7rY54zkjaZoWZfQ6+ZAxPqTLMDLX6PVpcLCDZgbO/1QjfMwFUIc74SzIUfsTCZF
	 uKrMGtNbLRVnQd2qKntwQSO/qIgUI4Rm6AUkLNAzHIexdW9g9qQfD3JGTyNpslU0cA
	 RfOx0R5GbSJ3saJms10cKicZFKYFMvC+93XTVafZBiauWcw3oIJLTibuDiEGC3QZwg
	 WYSPO/QtPYbXB/XaUOsim6eSblyGCmCfHasdZYHCksOsZvzbpmd0AgtKu7lKavlhr2
	 dfZgTtJ9nVSOsZLFjX8i0THGpzkFihJOCJrG6fc/bN7rbKoO0MNCY0oNjr24rjOSs6
	 d4pztjRMWU5Lw==
Message-ID: <sashiko-outbox-264745@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/9] spi: virtio: cleanup and small reworks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Francesco Valla" <francesco@valla.it>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 23:49:19 +0000

Sashiko has reviewed this 9-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-spi-vir=
tio-cleanup-v2-0-4c0cf8ad5a94@valla.it
