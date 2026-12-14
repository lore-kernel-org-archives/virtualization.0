Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232151;
	b=NqbPxKrtogex7hBmUTMSsU5kxvkdixegTDA4zeBGpHDBCa4kpTkBeb+Ow5/Ph5Oajpd5
	 GKTAMPjEKp3W2swB5hfvM/C6bJoA+qm70AhWVuSsTezyfrzkcxwB2+k/vDlePwaUqCuvl
	 cEHtVF7wlcrBT7QZ4ubDohaXC4JD+c+ETDHGcOzic4UuzQv4HrBKE+76W6zxPCjztmFLl
	 Jm9Gq89UUWkddRFRiYQySVD6jcUU0l79UHj5wjiGZP+oIc19zsv7kMVDHQbAGAyarSSrR
	 kSra80mreyJTDebrpod3I3jmZt3SJXtlu0nZFjC/pckQ8yzg9HaP067ts9eS5/gnonQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232151;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YLXiEHUOab+BtehOz6FtBBj1O7DOEYkZ4YfvC6U8a+E=;
	b=gwf4JUIDFPhF+J5hOE6am/W5naak4qTHpkPMrOmVzYzrZ303zeSNPGjsXEH7QO130/XD
	 pnPlVzLRta0QyLsXqhsl+1WFTjgGw3v6HcYZjwSoIZpyO5h4dHo9tlxR8OyNCm4cF9Acz
	 mmp7VsUmnRl25AcxfV3YNyEOqNtMilxqgBv7eBGdsTudjLrGNsG52BpLh/dLHpN8Yj7ws
	 fwrRD6c6FfHAKMfZOIA67jRFWyLX0r/oIZm0mER402F7rgN7EpcW6KDtYe8ZvEduOrhoE
	 yc438rySted3dPSr1LeK98Za9ET9gwU+QIA9FDcSlx5XgZandBGYzafJ/GM1RBYfXvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CbDL6/sB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2893B606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbDL6/sB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AAAE1F00936;
	Mon, 14 Dec 2026 07:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797232150;
	bh=YLXiEHUOab+BtehOz6FtBBj1O7DOEYkZ4YfvC6U8a+E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CbDL6/sBsHqu0JQHECeg6iOyWERbhONAjtyoA3J1RBLWVPfLqNIVyFYL7/saJOif0
	 DyuXI3cH+akD3qny0z0YZHNHvd6hcQUdv3rcGPFioR6w6FR9JVMi6LlN4j7RnPqgBl
	 PwlAtqpf2k1y7HEVBFXFnpywWSE7YfRHigJRhM5MjONFEjbzWjXgeMe2ZTcMFqP5p8
	 8s/QyTUvlF2cdBcuRwKHiw+Hr7TNA127Dx6KeYuWyXlagwyzXPHnybU15766FY2KVJ
	 tf4R3VfXrZ1jXmKmdh2tgcuev6ZTUmHXVRQKccnf+L8QGTco9YFQJ8X2/jC+5Xu7Yk
	 Ra4ynkfVF0seQ==
Message-ID: <sashiko-outbox-267956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vduse: prefer mem_is_zero() over custom helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Antipov" <dmantipov@yandex.ru>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214070455.1471287-1-dmantipov@yandex.ru>
References: <20261214070455.1471287-1-dmantipov@yandex.ru>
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
Date: Mon, 14 Dec 2026 07:09:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vduse: redundant (const char *) casts kept at mem_is_zero() call
  sites
--

commit dd9d1aafb818418214c86eb39e6330eff6802463
Author: Dmitry Antipov <dmantipov@yandex.ru>

vduse: prefer mem_is_zero() over custom helper

This commit removes the custom is_mem_zero() helper from vduse_dev.c and
replaces its callers with mem_is_zero() from linux/string.h.

> diff --git a/drivers/vdpa/vdpa_user/vduse_dev.c b/drivers/vdpa/vdpa_user/=
vduse_dev.c
> index f953353b50b4a..b78f352ed40e3 100644
> --- a/drivers/vdpa/vdpa_user/vduse_dev.c
> +++ b/drivers/vdpa/vdpa_user/vduse_dev.c

[ ... ]

> @@ -454,7 +444,7 @@ static ssize_t vduse_dev_write_iter(struct kiocb *ioc=
b, struct iov_iter *from)
>  	if (ret !=3D sizeof(resp))
>  		return -EINVAL;
> =20
> -	if (!is_mem_zero((const char *)resp.reserved, sizeof(resp.reserved)))
> +	if (!mem_is_zero((const char *)resp.reserved, sizeof(resp.reserved)))
>  		return -EINVAL;
> =20
>  	spin_lock(&dev->msg_lock);

[Severity: Low]
Can the (const char *) casts be dropped now?  Unlike the removed
is_mem_zero(), mem_is_zero() takes a const void * argument, so the casts
here and at the remaining call sites in vduse_dev_ioctl() and
vduse_validate_config() are no longer needed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214070455.1471=
287-1-dmantipov@yandex.ru?part=3D1
