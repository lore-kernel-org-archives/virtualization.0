Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436792;
	b=PR2GqmlPOJA3/ii8cJYMlZ1f4LNrrbiX9U8N3YtlTV775lms5vXiliNkTWueZCTCq15/
	 TdG3JGfX+hbvQQ4Azuv3wTSCDxNNdrGkIOdmKJjnLEIC3ZF0Yvof6gvlaTHBDUlH4Z2JD
	 ATahCq8nCALGcf3iktkZDikx/8L4DbruVG7z4XPKUlLMDK50H43os1Z0LbgPuMzceIQex
	 Rc62CuISi7e1aIy7d/bnPyUIsiDKiFwyzgFV6h95+YtueYR1ddURKe7pKgK5agYDKa+ya
	 5vHnXtv8tLFD8tZJFTJkNQN6K9TpEDzCOpvvBJAg5Ouz4zuWPDDJg1rIJi5vjOm6JTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EdqIuTSoAmCPIjLmbgHmGJ24xcrMsKUtIzzFgyIx990=;
	b=VPv4PNpK5SGP7Cg7Kf7VjHXyLPKnMoFMMlGa0RFiZDOvYMQ/I3NM2VNJTo7OPhGssOSs
	 ++ME786Qhp8RwlCJ9TWsODmoMknzPj5jQniwdj4bwrkQ9r1Quut7LEqJh3RZJjosffDlB
	 q3MVkYnN6j4hV0RXbPVKOYmKQs4FQbjRhhuMZYhqAkzPS9CGFn4d+p+ot9QIPN2uh4QbA
	 MNp3ukQcvWOcz1ys+5UB77MWJIbQLBbjNS423u7XQL7SwwQjkZEpnkdF0QlbPoG519MVs
	 7spajQx5J9k9QuSaexhXjtswXETJuECplqfPMn/9GdVAjRzjbtta/VD61MfY97a46+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iyPc5Icr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50574606A32F
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 15:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iyPc5Icr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03A831F01570;
	Wed, 16 Dec 2026 15:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436792;
	bh=EdqIuTSoAmCPIjLmbgHmGJ24xcrMsKUtIzzFgyIx990=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iyPc5IcrXCxthMncmhUBGBFdsDY54EvuyTrxHc9pAylEd8Z8SYpDeHJVLFtjQ/2P6
	 2kxXjJeaOxJIAN0E8APnLvfcQ/H/A8GCWGGeXaaR8/1BiB4T71QjIwFhGVOSYwLz60
	 1wZOH2KhiNWNFRnzK6eJr7RbVWJDcTjtD4xHyJMymaySZTJ7rlmVXGmCvCRPaDEHRT
	 qIgQfDXjOwfmGKAoV2PZgjyWVXuaMJHsT7kbmk34gqackbvBgOYqSlnv7kYMTUU5Gl
	 g21UJH4kUbLovZM9KNPjUm7I3eijeCdrKaB9KspAgOlWB4iLfoYZAFUiGYDRFoD37Q
	 YQF/s4SdaV8WA==
Message-ID: <sashiko-outbox-273391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 0/4] vsock: fix loopback ns local-mode SEQPACKET
 permission
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Luczaj" <mhal@rbox.co>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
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
Date: Wed, 16 Dec 2026 15:59:51 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("selftests/vsock: parametrize __test_loopback_two_net..."): 1
  potential issue (1 Medium)
- Patch 4 ("selftests/vsock: extend loopback tests with SEQPACKET"): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-vsock-ns-l=
oopback-seqpack-v1-0-c9a98e4aeb34@rbox.co
