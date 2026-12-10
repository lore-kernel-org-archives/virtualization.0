Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920904;
	b=J3JxYfR8lw9fJQPBmYu69ieZ/IkVE9HmUFeoNh5mvl4k8ofWyz2tm5PESbNsCFoSWOF2
	 NuyX/goz0VCswzgbUKvQFzyYUw4rl55NCrF42pwQwX2dkAv77DNyP9hiS04hJvtvWugcE
	 bvoW+11+dBHySx750J4vjfCXy6XDCSnTeKBM4ue1Gf8BpO4cC0DJx9rIMasg7W8nnvt4W
	 4UY5BfahNL1M5r33OdFty9es4xKUQfxGFPD9WC9m+W8guZFVBzCR7+lu920qom0CRLOZ3
	 O7mw1nHxQjm0FiMGRxQJEQawZ4jsrF5q1i5ktZnEw1InETWF9D+4NKiAB3xM7g5LMKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=69vkA/6u2aDxIkvCB/1r4HyDqsFVcinAt1klYLFlAD0=;
	b=aANkzYsXvxhAXTMkylCafYJPltPuOUm2q/v0xOqUzCTQL2trR1gnIkBfUa/4N312mHRG
	 9F4mqDMqngoTqlDOAXZAidEO0NuHdAiuPHXLfjYFPM5SeTKWzga352iRRlWales+acvz/
	 OEfFqLQhWujNJaX5/O/7s51tSLNPDUZ8RGVt/F6bDghhR2sTqpWc7cENV26EZpu7VNpXt
	 23FvPlX+mnLcuyhpIlSPUtTJGNmI+gAwlpEzM3ogUcZQi/XrML3CQN7OEARLFF42CWWb9
	 y06urOxgKVKYmE+O2UWAbhmMW43TLqpVRqsoECKWJN0OrGbGOyzkVj7eucank3gb4iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWDTgwtu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0660B606A6B1
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 16:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWDTgwtu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C68E1F00A04;
	Thu, 10 Dec 2026 16:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920903;
	bh=69vkA/6u2aDxIkvCB/1r4HyDqsFVcinAt1klYLFlAD0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BWDTgwtubv8aMtmOzm2BLBJINHvbb7tr2fDqWmSxoLHZ17KDyH/hbXQ5lfDof0gOH
	 +wdOyRr+2l9iOfMisNwOQ0CzOkfs1fdKDHSUcPqWkuH9tBYaDrX/9Z3zSb9S8FYRRK
	 PLG7GwhJ0u1/kexoXOmlCbtQMV8nh2pc3+7pbqcNYoHad6X/1fV9hbZE7dl/I8o/4t
	 iNmsqC29Lyy3WJ2sfnbiYkYnXx9o/3Nzpqu7rBtf90p1q9iwVQE7I5FX04wchLlV4D
	 xWGvtm4YMI6sSr+/O+FpiLd6lpa6329MPbZE4G6owbLoTzORsLjmWVNXy4A4K4Le6Y
	 E71Bu1M33KIaQ==
Message-ID: <sashiko-outbox-261636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 0/4] virtio_net: send coalescing CVQ commands without rtnl
 and allow them in VDUSE
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>
In-Reply-To: <20261209164104.205631-1-eperezma@redhat.com>
References: <20261209164104.205631-1-eperezma@redhat.com>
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
Date: Thu, 10 Dec 2026 16:41:43 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("virtio_net: request ops lock"): 3 potential issues (2 High,
  1 Low)
- Patch 4 ("vduse: allow the virtio-net control virtqueue for co..."): 4
  potential issues (3 High, 1 Low)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209164104.2056=
31-1-eperezma@redhat.com
