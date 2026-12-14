Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249943;
	b=St+CBvz+lhcOM6J5VlSfI4CJyEUdxGVKrvE83nv0v5ZOkYgEZNpbqWqTS/sfFsYX3RnJ
	 0PC1OXAj+k+jv2jtb2jBeIZtNaiYbaGGRnm4yrgNdYQHspH6RIEAuT5U+FNK/e20D2NKT
	 CCAK8D6JQXp930ipCiIXjWlEx1MFnN7vuFL1CFuZ1jHzyOVv8/oU/gD4ZMllU/VdbOE98
	 5nO0Ff5hMuIKmUJCTeejkAY0lfvVsozdnYAzcBvL+AZcPuP0MKR0gr1+OVBtjhJb2swd5
	 hXi/gEm6AE5DIGSB6/C0Y9kRtOMyGNyVWESJ21r1DskAI5YEFJwZTkDciQRNh6xkX1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ai+yOrpodOGAeXmmMIqGRt+wcqxSCr2/ULRPo/TKqEg=;
	b=hDSSCMgq+/5wdB3TYd0Rfu1+gp4Xaq42X9AXoPmOM7w9VFGJQANGi19YcGgbvcZyplgs
	 AtY8dEeyfJcsCYwtSsi9b/1McfUO8+MxFuWNSC+/rWbW1aZ0FL5QcvsnYFZNtiHQU7c/B
	 4yiV6RCaaS+PgEbUEcs5rF3EaWCI30jE1EX0IsHFEKN+yg2Tg71HQSyRJQzKY8JfXpehW
	 FfrXPg3SF6h2sd/a77b8WD+Sv5OA2em7Vg0nKFKFzDYQx/CqZC/4EZQcezqVsw9PyUn0v
	 3qD2JE+lcWDXXqEihXN5BVH6fRCeQQVtbj+gf33TRDyro/SZcKRpFpSveOt0QSsTD9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0APRsewx;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D4F606A32D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 12:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D4F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0APRsewx
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso2483738f8f.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 04:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797249941; x=1797854741; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ai+yOrpodOGAeXmmMIqGRt+wcqxSCr2/ULRPo/TKqEg=;
        b=0APRsewxYZ9PGmRop0sn/htWbh+1AFt9xN96+yD44NdUwkWMB890lGlQ5wH2tfxyd9
         Y94IIswQvYZt4F33frhIx+o77PLoHskrXt4AnVCHvnGMc3SKnCGGO9wmpO6RmcG5IG6i
         Rkw0ZX/OUVoxfWkkvXUzG3jJmAhLdTaK+G5GdMOaIt3XKPTsC9PLIIHGip5Jz3972WNt
         eFAV3CL+iYWQy52Y2MTdGvVRVtxODpeiS1mCZZmavoqZ1vfD4ULlgBfyixcihK/dPtN6
         2CU9QROFR7N0ul/CVRDHaZBBoNj/ncP2ommkeDyRLiXuT+1xDqpw1dJlHmlWTLEiabOm
         mS2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249941; x=1797854741;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ai+yOrpodOGAeXmmMIqGRt+wcqxSCr2/ULRPo/TKqEg=;
        b=iXf1SZj+ZHXv92JqqGS/vZexgXKVoQ5ggxaZn2oE6Gx6vpWMPWq/PYio3GCS+IDQ1L
         vlfGWhFFPsFuHSqNH0UQKR716mJqedUNpNj5DLMRIGPT3Fj5OEevDB72JBcT4QWUobE8
         R0CSDFcTW5q0qv/QciRG8Q+j/uAwZa19GJWDhBDRkzwFd+3yt3JEj9SHliOow6cYOrgf
         BdYEEQVFGr2AaFZjQmNjF1W2kVnHeVORyhFPi5FuCeWR5yLrag8+MH3HvsuS7ggVOaoi
         p7PyzXYgV1Ak5QyKtDCDrGRkSySc71WX3/peVM8w9vmAO/8EjfRA1IZJazoWFsdzwPTG
         nNUw==
X-Forwarded-Encrypted: i=1; AL+hErHw/fZ6LYFADLpz2JTCI0GuhN29+RMYCg2YeFNOeWb9n73yCF5tAijWkviETSgo6GXhz44mNSPAyIfGSseZ1g==@lists.linux.dev
X-Gm-Message-State: AB4q+uESgvUbJRcc1HTmYs+K39hHGRuloW4oNO0wN1ePnXw4GmrysnQ/
	viZLvocX/1/s8+mqjiUiyEqTDfKmbotOrcGWFXg2YHEkVfVH7ZmrMJRJ
X-Gm-Gg: AZFdTZdf6x95ZfnyuKW8vE9FQTbeYDOcpKdw/GMBebonbVSOtR3H6/UaZCnDLL3CAZj
	dQAxRQfnlJmE6WogGsXX5ZhkzbGUo3kNzWp8m46tARVamVkZ0U0eCff4pDvOyJp0OtvL1ZjjR5Z
	2JXHG3IIivrf6DOPCduydD0flPccndCtb+ujvuk/Lmo6yEkq/3DsrFa9QjVGmtNipYMEW13/eHp
	NWR6SN0f3G7kOXvp1m2jrWv0S+shkhXLEmdJfsU7g7ebA9t2yKQseLq51NppOEwsk+kp+A9OhLr
	8Wf8Og62pIxqOPFBwfAKSfG4QP8RjJBy3hb481RPbriI12VlP95kkxXPTYQjyAJaEu6qQ3pdLu5
	J+FgM6+bSPj0T8+iCdonvY5n8Js2L5nuIGONe+9TeuC7UPucsI5WDq/hE/3UZfdGp+zlWYqB+FC
	J2BZRkPhC4iIEJf7Q0dhfiT5hJrJRg8i3LsGtI3mPnju8LOULY08JKP0n9vzZcm8re7+a3yzg0v
	cSBT7Xd4TRpXKcZG7XZZUNpkvz5osJOF22IwOU0Zvy4AsMRxtjxzNgbYZiXIF2Wqcl/wFPLo33/
	5iBzHR5EJPb7krxGZSrZDSY3jDUVp5DpEEM=
X-Received: by 2002:a5d:6f0d:0:b0:4d0:ceb6:cbd8 with SMTP id ffacd0b85a97d-4e55532f2b9mr9747422f8f.6.1797249941056;
        Mon, 14 Dec 2026 04:05:41 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:e717:f228:b901:d540])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm9482792f8f.59.2026.12.14.04.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:05:40 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Paolo Abeni <pabeni@redhat.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] virtio: Remove debugfs entries when device_add() fails
Date: Mon, 14 Dec 2026 13:05:33 +0100
Message-ID: <20261214120535.786871-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130192040.1931044-1-stjepan.poljak@gmail.com>
References: <20261130192040.1931044-1-stjepan.poljak@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 08:20:27PM +0100, Stjepan Poljak wrote:
> register_virtio_device() creates the device's debugfs directory before
> calling device_add(), but the device_add() error path does not remove
> it.

Gentle ping on this one. It fixes a use-after-free through stale
debugfs entries left behind on the device_add() failure path,
reproduced with KASAN and fail-nth fault injection.

Happy to respin if anything needs changing.

Thanks,
Stjepan
