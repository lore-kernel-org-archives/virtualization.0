Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567490;
	b=h0zcIKhKM9bCcN5GO8uOOXGLLhlxBTOKx9OaSGCOZHjEgeFhi+yvXW3+VY4FmluoaHOv
	 cfN75IlxbiGawdxhnJsCzJ23RjpoTXXeEY6m4qKR9sdwqVEge+47r6QLwdak4PMDdKkzL
	 Bm2ktPVjbOPFF7308yIdwbP6/WXb9uJQI9a8bg1cVujazZQuhRUWGLFqBKawXKqWJAlik
	 siH50Sw949GQRhpBMn7SQjr3C++I/2psZXlAjs6eSduXkt4JPHJ9+sLP3/cFpbjmqIEUI
	 XRR0kdNf/zOrk5X1bt2WhDqrOWiD4Cug1fu7Lwu3y2k6c2UzP68tE9WqOkNQtUUlJ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/74PQU6VGZAOuuWOW+/PbJYfOy4lje0qfSn8E9m7YQ8=;
	b=Xz85UCVAAMQ2YNADadBbxzGPUOQ0xwBok7LyeOM8InLqRXtoe47YGVhnG41P5n8/lCbT
	 HEb8H/gwGQDx3XbxtHIRw6PDFKXaE5Lw3iA4/1SMfJEUaIPgChjvIke5fOEd7lKn+8nIe
	 WlG0Nto9a1rAAPWjEGBTVF/P4UoXm+7EGaul0SIdQ4hiuKW6qqFnGIOvVJMq1FCiGR8vT
	 F3CZk6w5fkl1cP9WWQjW20YRYjHt8OtbDMtM9HIuUUKyH2PHCDDrOLidPotsW79Yoy1Ao
	 ydc2XRpEm1Z0deYNGmVonKckwfrJydJwXVAbimCSuOgx+0jqz8CXJ2BY+PmpFcGgYxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2Noc91c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A76606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 18:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2Noc91c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F6931F000D9;
	Tue, 29 Dec 2026 18:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567489;
	bh=/74PQU6VGZAOuuWOW+/PbJYfOy4lje0qfSn8E9m7YQ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k2Noc91cD9Yw40QTpyiTYgTMqB7DhuXpErIecV6XXFKYfF2D1mDR/JduIJSV0UBim
	 14V9FRPL9HG9z1gjx+OKXcuwYGIhtie/k/slwpwRzbj/m2uB+PlSMmJ/FHtyHlDscp
	 jDfxil5s4onz6fCQB6eJmhPkOwzoS/h/daHW7K7x7jXwOlgKxxDbicmnRxRgi2tlKw
	 dB8smgtKKBii0ezpQhsNTqZ0/ngj7W/swkHSCQKF+oZReAT4H/S1yywvVu2c1QYmRs
	 iLty2H1peYDmFn+KAAxKmL/JBjSsXZ106Ie+mN500addB/EWoWTLNn0ipxvxyKZ8qZ
	 BZMqX3NIZviHQ==
Message-ID: <sashiko-outbox-291934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 0/2] virtio_net: fix XDP send queue selection
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229175058.577998-1-omermetekaya0@gmail.com>
References: <20261229175058.577998-1-omermetekaya0@gmail.com>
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
Date: Tue, 29 Dec 2026 18:04:49 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229175058.5779=
98-1-omermetekaya0@gmail.com
