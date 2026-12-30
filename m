Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592395;
	b=uRQadmP6H9uDGm0b6h2I2C7MwOF7Q0im+KvJCXDsanhMmzf6yb6SG4I7JAH6px/zd/xQ
	 0M1Q8ge+782ZJxIp37gJOJhmDSwMhUY4cXAlkM3kIkeNpAmzupIyr6Qt8JjvJOdIHAVPG
	 DJ4w+vkqbDxayqeMIIReaUEWPsgJT10v5hBH65fSxGAUufQsuLzGAt12BRWKJIuK+Hq+O
	 +5JGKgoP0K2JGEBaHgdYtUV6pxWej9mSvJgfFR/PaRopgWZfl8T0r1qUBURR20OqV3kgv
	 SH8kIRErkxfRUwlufCFyccd+pepafXps/6b9Q3Rpuxw73kYppiYbi3CBo8BDJjQX9TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tTJck3A+podWP1Jsof3e+1x/Ty5+FiLLDgMyEJtkfbU=;
	b=OkiZN9T+tCR4yjK0+q4het+AyQ9YdK/wi3DUGCjYkQi0PApgVdvKqmJ/zSV6+juMENM7
	 hSPeegdrsVPCm3sU4nVwkmNgILPZWmbIuAXAx1Hb7uoCBLEuJe3q8kmzGwjhWTT/sk/B8
	 d10LKrmKbVrTyz+HSae6P4Duw8J4OhUxdbX9yowvyDzYPaqG8rtK6l/4iVREhiL99eN1J
	 cK1US+Of8wnV+exprw+998JXJCadWSN72UvopDDmUlfu7lAt52kTsbs73O9MVYl3k3XoP
	 ZsMtM6JFODg8Y2ua1iLoN4RcCCd3F3VvqeHW0ARcFLgjkqP9AUV1wRv6IkurojSK67A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FL4KKf2Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB51606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 00:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FL4KKf2Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F9C21F000D9;
	Wed, 30 Dec 2026 00:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798592395;
	bh=tTJck3A+podWP1Jsof3e+1x/Ty5+FiLLDgMyEJtkfbU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FL4KKf2YmV5W8UFnUP6np38TEFzvAvDPzF+59R5Oy17hKKqeSmpqiXfTOj3HeehOL
	 77T/xQmjRCfvEMRpJPa8YQPOTnZtJB8M/nVfYSmH+EA7mItSlWjHIGmVroLptCqHyJ
	 I/aJrLhQefsqzdihJ9AqqCiqIsVZR7aJ1PgMGtUdc847c8n6cT2APwIpbEXTmfWFqW
	 9ha18EYBnVmeOqWY4RlhuzzxwazFLC7pWzu2cIAkJxl7+/BE5RjssSuH0I90yqsgmI
	 W2pt4c/Kc8g25KdgzkXXeP8yQOmSkpLFPbytOxxCAGlLUmIaayhE0Pta7CQy4O6LjF
	 kPqKObuc9VIuw==
Message-ID: <sashiko-outbox-292220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 0/4] drm/virtio: fix failed resume and suspend races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261230004141.3556022-1-wahidzk0091@gmail.com>
References: <20261230004141.3556022-1-wahidzk0091@gmail.com>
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
Date: Wed, 30 Dec 2026 00:59:54 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("drm/virtio: release the suspended state on unbind"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230004141.3556=
022-1-wahidzk0091@gmail.com
