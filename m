Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927773;
	b=gcH1kNHnriKyMTibfYDAhQumDBGEldwS6SGO69EdWuPZlTSPHKEJ5qIT/Exh65dAZzql
	 bu9CYrqCPodccMYADNe2SPB/BmuDBYjv1r3Yl74RJCt7sgXP5qCHT0gsZszVLyppxpIPq
	 CQ3WVl2hDyzULXLI2DvJ05PPbi2Fi6YvmY6SJtoBWTriy0c39THpp4MWEFuk6pNMdUPB2
	 uY433joTCDlvz2Km+9puMKqeS5/BLNp0uG/LlRRptZJqRbCEwoLjTkM/gulfiEN3yCw8D
	 1965Yw+woZzYJ7TTBQEwQbhuj0SJwlrEoQ2m4R9xU4Io6Si3Gc/Ha2nie9u3dVzn8Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927773;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KsI/jkPu9+bz1Y9ksHeVccDx1++4M9WgJTAZbsJXpAk=;
	b=lYtbMZPbqjsqf6zFANAtVE8q833MAQNm9F0W7cD+FMY9EDxNKy37107pyQiXtyzFcG1b
	 JjDpnSIjjliEL9919NKN2Jtl6ekDMq8W6kQI5WHp/mXH8iFc6dcDFgZ6+yx1PzhQnT87l
	 iWMoJ5y03necdW3vzAGS3zrpTpmX8YsDIzvrnfuG3IcuLgknduuub9Dk0pvZd8cY2Vomq
	 oMXc1fNYzztNgFnMK/laG9COSy2Av769yYOWYlbt+kUqfMwy2Yopg8J9z8xp6aFrMlD6d
	 +696RXPN6X7/GBC9FMmw9+BSzX1aNWPeXg5wQHgKmE1P+CFAnGtbgrHoKihJbI1O77A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mU3bRuDh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524C9606A31A;
	Thu, 10 Dec 2026 18:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mU3bRuDh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F35E61F00936;
	Thu, 10 Dec 2026 18:36:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927773;
	bh=KsI/jkPu9+bz1Y9ksHeVccDx1++4M9WgJTAZbsJXpAk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mU3bRuDh0hyuRX0KeMb2akzhcFlYf0Nap9FcSsd3us9307CEiywOzeUwZDQwZXGqD
	 2k1/KBQnbY1gmPwoXZDlHiBv8120k4hUcsc7sDZLsc5VQOiH0cp3oJP+NLVPKDzOIc
	 b3dPP4JSXiADLm7e3pO5IAV941H3du1MzW/iuPGqWKk6erhw+dhYVOTd7FYxbU85GG
	 JdVtgKp5gOqDPvw2yDN+9RfVCFTkvHSJaTqGHHEGyKcrbYuxt0oiP6gh3RrYCrt7FC
	 4dm03/iVogQqcXeQ7LBAuOfkvBWzBK7y84Zj9dBQ3+WUOgp1iFi+Hwr6OItbQUFTpB
	 WLFRLCXKvQoew==
Message-ID: <sashiko-outbox-261857@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] vhost: report the IOTLB file as writable in poll
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209-nowait-vhost-v2-1-4fdb58124b3c@kernel.dk>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-1-4fdb58124b3c@kernel.dk>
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
Date: Thu, 10 Dec 2026 18:36:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vhost: missing Fixes trailer for vhost_chr_poll() bug fix
--

commit d6d23c01d9f814a12ae04695c053367fed5ab1b5
Author: Jens Axboe <axboe@kernel.dk>

> vhost: report the IOTLB file as writable in poll
>
> vhost_chr_poll() only ever reports EPOLLIN, for a pending IOTLB message.
> Writing an IOTLB message doesn't wait for anything, yet poll never says
> the file is writable. A caller that waits for EPOLLOUT before writing
> waits forever.
>
> io_uring is one such caller. The file doesn't have FMODE_NOWAIT set and
> isn't O_NONBLOCK, hence a write is only attempted once poll reports the
> file as writable. That never happens, and the write never completes.
>
> Always report EPOLLOUT, a write can always be done.
>
> Cc: "Michael S. Tsirkin" <mst@redhat.com>
> Cc: Jason Wang <jasowangio@gmail.com>
> Cc: "Eugenio P=C3=A9rez" <eperezma@redhat.com>
> Cc: kvm@vger.kernel.org
> Cc: virtualization@lists.linux.dev
> Cc: netdev@vger.kernel.org
> Signed-off-by: Jens Axboe <axboe@kernel.dk>

[Severity: Low]
This fixes a bug in vhost_chr_poll() where writable poll events were
omitted when device IOTLB support was added.  Should this include:

  Fixes: 6b1e6cc7855b ("vhost: new device IOTLB API")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nowait-vho=
st-v2-0-4fdb58124b3c@kernel.dk?part=3D1
