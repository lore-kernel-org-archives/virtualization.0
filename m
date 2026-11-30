Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043130;
	b=OO9ppZ2Qqq0YOQLJbNvnBOAayigVOY+MKhobwTZ5uaBY/TV3l4h+0tiHp3+I8enLbdQv
	 Afvis/lsUkqU9+GCWdbjC85VA7c574r5zbloi3us0udtkoSKHf/qpLQw6RVmzS4ylNRMQ
	 d1UAz+3jc84yOA+GFaQHG33OiN8yLGny2LadPz/+FGHuNVZRG+0uizEqmZvN28K4DGVhd
	 64v6TcIgS5g0kJ+mXZhGbcpw4vv10a5ez7pVy9DVtc2QS+V7jNB4aW4y83V3zKF2wYGTH
	 D9havMKDskI8lLxewaWGrkGb+2P9ROWe4CwTrylD3Fh8acvxFKN2FbMEylNoi6aasbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043130;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lgnyckRtAQ3iCDXKHHwumQORMsKOfM9Y86T96wqe1Ko=;
	b=YUs+41yMJRzPnwLO7EjtgPN6dJ588aeKnX8HqxAu2WGBe5f12ZRHgvIrQOrwKRtxbhxK
	 SSJPoAv8lfncQZUVzUPktIrBaLLEpumKh1GezQrZFoQ64loc33Hb7puhT1Q48+0CL3oIE
	 eMF3Bvizn6VkfyMaR1xk5VBYgvIi5IZa7fUbuDOFi1EtmIno0SU6AyYa1hOLDllu9wmCj
	 xT2q2QBkG+VNa1ou2dqIKnHrxfsOmWehyU3Lsypy0yyKON0WZQD4fqt4z0nZjVdKbbL5/
	 tFC84l+9AAEhVOcRkgzs80zGfjYpMgD337RNCcu3iFwXnZswik14TiGQja/pg+314pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWr8uAts;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84466606A31C
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 12:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWr8uAts
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D98F91F0093A;
	Mon, 30 Nov 2026 12:52:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043130;
	bh=lgnyckRtAQ3iCDXKHHwumQORMsKOfM9Y86T96wqe1Ko=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OWr8uAtsldcfJioO91w4NKuCfbVYMuozoE24zlccNg/1O4sW1nmbno/QUHJgLVPob
	 2g+ScI3Z572UWikPz4hkFDAnWP3IdoaovxOKYtugFda56rfB6u1CHK8yYzmRXYDaii
	 7O1fp9jWn+47HPmFVA/HlvVkBIosry4ejKQTr10zWMybOfJwrGipiwX/MZ8HHD3W6F
	 p0tnj6pPCViqC1y6Y6r6PqFBtQBpnQwZPvCgkzM1nFhI7cd4IhKk1Z+KYhN8qT1YbO
	 Ge8DPvBaJWI16UlLDcuFSOntJv3CdTUKZJW+iYECRv8P3PIrkubk3wRaxqZAIlhmOq
	 XmLKFwIQQINZQ==
Message-ID: <sashiko-outbox-241099@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: virtio: report device xruns from the pointer
 callbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261130124434.474178-1-ericcurtin17@gmail.com>
References: <20261130124434.474178-1-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 12:52:09 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

> The pointer callbacks stopped checking xfer_xrun when the ack callback
> was introduced, so an xrun event from the device was never reported.
> Return SNDRV_PCM_POS_XRUN when it is set.
>=20
> Fixes: fe981e67568c ("ALSA: virtio: use ack callback")
> Signed-off-by: Eric Curtin <ericcurtin17@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130124434.4741=
78-1-ericcurtin17@gmail.com?part=3D1
