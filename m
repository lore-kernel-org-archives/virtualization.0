Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436682;
	b=PqoaC6YH1Z3ASESwhBhQnq2FUvpxc2AyojiWfrlggs7J2Ev0Eth0y1MoZoZHQko0RVzI
	 7GrbH9v/4INgFYXaR70XoURnGEz6vyIcFTHKkuUlNyguMZN3Jqy90s82cECf1xRxDyh91
	 3pl1srV8B4Zrw3grHBo339//0KacwTanGNUeZk+KsfNmTFeU9xPnG6CuRGdA8a+w8iaAw
	 vyklx/GKoavpy70ot+eBED/A3MXDhz4pM9V7ilQBODYXVkD1IlDLgQvfRyQCTwrlZvtoQ
	 F564rwkM9WKwBcF5z84ubPDGGsbeaS6QZgzctFRhSu3XwdIWlQexO0OLwUO0uQAyNDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436682;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IATwRhGDCLT0AqZ+nw1abTwhd3uRhY9FCMJ3qxi9+2Y=;
	b=dsVGTl39wLFcoQhWTdlvIRnBB1xp7JEcmapSU59dnHrEFoNSGKWecQALW+eWibBbTWfP
	 EL/X+odq+MMf4RPktgRhabJ8nYv6LWL7iPGSSCxgl/k/i69bnUKsa9dE20QNEZhHKtFXW
	 mzH66cM5pbUTmeRreGdVh8ueJq6CxFd2XF8RwBcsvbRSgfE4IFd0GFYLAeQKNp4E+5eC/
	 yidK+IX/9MWfhG1xYtkfQr2afUk0ayf3YQPArTmFCQSc1GZCJieaB0vmRKCHjWrCjaOh1
	 B3Wm9ylAg4tuTUh3xmq9OEtnhfzrDHt3Shj06XQl9PGcQsSBiVjITQfYsDagbEAesHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=if1GSI2k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34260606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 05:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=if1GSI2k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91AAB1F000D9;
	Mon, 28 Dec 2026 05:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798436681;
	bh=IATwRhGDCLT0AqZ+nw1abTwhd3uRhY9FCMJ3qxi9+2Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=if1GSI2kanS4QEZp1ulogTpHGJocr/L3HlCm1r2DjtDpv/bVCl4qW7nctRA4sMTUJ
	 +5sUmG1OVAZrLirqsLnN7dZh2lpN8oMuwv7i4MNxEZthzccNOd7dvsRPFcJRvlgAik
	 NVisL8idw6xDj46BlYZ0KvvGCq+UxyOsTksjK4ER3jTqFSkmOA3kJKPvVDPeYSDOhF
	 3BSgTV+HIYsRwkKYXc5ubG2g36GMhWUxScWFwumRPxrlf42cRaFi2GBf2TVlYd62U/
	 XaiZOVixR0KlZMIfP+aik3ZXEqIwz9S/flc3fQv104jjGknMKgiR2xqVACkiUCEGCQ
	 M5Bwc6WKKPmtw==
Message-ID: <sashiko-outbox-290007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 net] selftests: virtio_net: fail on MAC assignment
 type read errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harshit Mogalapalli" <harshit.m.mogalapalli@oracle.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228053828.1970602-1-harshit.m.mogalapalli@oracle.com>
References: <20261228053828.1970602-1-harshit.m.mogalapalli@oracle.com>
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
Date: Mon, 28 Dec 2026 05:44:41 +0000

> When VIRTIO_NET_F_MAC is filtered out, virtio_net generates a random
> MAC address. The filtered check in f_mac_test() treats any nonzero
> exit status from grep as success, so a failure to read
> addr_assign_type passes the check.
>=20
> Require a whole-line match for NET_ADDR_RANDOM (1) or NET_ADDR_SET
> (3) and use check_err() to fail on a mismatch or read error.
> Userspace can replace the random MAC between rebind and the check,
> as systemd-udevd can do with MACAddressPolicy=3Dpersistent.
>=20
> In a two-interface QEMU guest, the test passes with the driver's
> random MAC and after a userspace MAC change. Temporarily removing
> the expected sysfs path fails the assignment check.
>=20
> Fixes: ccfaed04db5e ("selftests: virtio_net: add initial tests")
> Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228053828.1970=
602-1-harshit.m.mogalapalli@oracle.com?part=3D1
