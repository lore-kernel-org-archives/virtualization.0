Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398387;
	b=AH7hlcOU9fSeVFqZQG84EB4vgjGweCsvO93v87tP0Ab5dcdBs2UK/GkyJo9KzYIp8VxJ
	 FgHXEZv2cRAsVEq7XqL5rMI41z+5HvV6PG2DAG7HCUk8xi1rFOvwBSQCRbc7Q+snBV7YD
	 oB36sCNzoktklxCr2OI3p2eNfDY2Ar0frSqKKUUazS5ABLICaq6klcl758NyympUp8xL4
	 H5QW7aCcNtFvzaCiIa59yNQpaXJ5BklBKc517BaZAGnGbn3/rluJZHydchGm9J7PY/Qj1
	 WYDPYF0tBx14FzziVrmwItRWP/MaiFfKXXSVcegbTuUO9EaUJPsRaV/a3foNrN72PAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=gjRzl2UIBcucYc9+n4M96MyBt3IhzghRuXbRelheuPQ=;
	b=KwZ1N4gYF59f5FflgIoo4hz+OJpYRoYtEIAT0UMYMhpZdpsUlNWqZPPzOPGESu1x6s08
	 T0QobjIiLQyk8+1UPHHJY8kBkNsD26MMOt9n8dE9erHbI4LU7O9BWiOzh9kG2xnTZ8+wv
	 Q+zDOdebCOxJaqAhSJEDexSHHkC+y4mt/4ghlSV+0gJ0EpGxiECW6WbWUM9otqw0MLBLX
	 brP5/2wOtTBI5TXcxeUye/ZReDXws/Vh6bTkhU1dfqpuSEHDvkajv8lYIcLp2HUwd25TK
	 L5j9EFp+15I9oiWJPbuvfsfNL5W0LsIJBz+3tkW+Y1YfluAVkRn1lAC+Iu8lw9FibqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0blBMMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B53606A322
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 15:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0blBMMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F2041F000CE;
	Fri,  4 Dec 2026 15:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398386;
	bh=gjRzl2UIBcucYc9+n4M96MyBt3IhzghRuXbRelheuPQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F0blBMMIEfl/4BHyvyjyV9/qbhSW7Effb0P6l0NkjH7LTw6MP2qJPkUb2cV0KKVDs
	 gCLdTMm70V5HZsGHqY1ZPO35UWxl3qcPgqa0YPUim68oBctcKr73lfZoHDTP+2gNDj
	 fMxEHWnmWE9yVm2N0nmNA9RQl0G5rxq4GBhXJews6ZrHK1/pjNx/FzHnDfRKe2z+Yb
	 curHHfqliha07fZeoKSUOsamFRc4iLrFFQu0YZAXS0H1E0Mv8yaXDbD+nC+vDCVAN1
	 NG2kd2qewOem/GrEYOa9nctrudNVgd+tBTiBUQCMbFn/uhUrhAmjV3Zf/aEijm73E+
	 uddv2zOzeL0SQ==
Message-ID: <sashiko-outbox-250115@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v7 0/2] vsock/virtio: reduce RX per-packet
 socket overhead
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Jia" <physicalmtea@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261204151103.113676-1-physicalmtea@gmail.com>
References: <20261204151103.113676-1-physicalmtea@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:33:05 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204151103.1136=
76-1-physicalmtea@gmail.com
