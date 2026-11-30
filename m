Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796081108;
	b=J6KAms/MuvgeiFH8QlA0mtgKu7j2byyFxOa3UyPMQFNhVEUOMKb/d5zjjGytp1DFuWLf
	 DdNugplIflmo25lzBBeM99belY/lju5Beaw2wugsbz6DpwOGU34PrvhuzOHbCEwChVR5d
	 5GECdOEbDINvZoMwwJeozlGbVwXkWTMdPMlfTjr0GdquoGc2EaJ+v/0CloK8wXU4Z+T9v
	 pfyobqdVTRpiR+hL1ocq16prEXoA7Li/KC74cR7yWd32BULhI1P1UhjvkjYRGlTrsUy+x
	 rJlm6/IbmPp8N+j5xIHPKIMgkGyrEUD4sYeQyucA61WxE5r/MbKexAtsByFwzuszu4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796081108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=tsx0Sa2Up8LEdKg47LF2IirM0lRFMSQ5X6zuH8MJVwM=;
	b=aJaXbDiQxBFZ+prphYOPRftYedy5fj/0HmlTJ3UMMbzGZeBsgoblQKgYGFFjiQMaK+EF
	 FkKkc65JF5wKPNOSFXCEd4MWRaj8BMUo7z+bx5YLk+WUkUYlkqrimGuUxZ5JkRECq1LFM
	 BqBsYzF/hXepyerxzwprLo3m0OO9nOLmy+xwmsPGnQAN8tD+5/WQ00d5wRGrXFc+4JFpG
	 KYgB/5JjAzN/L2CZHhqHZUYFbhbDQwJL39yMf2G6pEi4bRBHeMihYnUyVN0L94UigvPG3
	 Hj92ODXhaUZQ81hk2Xwl51EZeql3Oqb9N2QOQ86p+etH/v5PzfcyuK3kfIPc7+PopcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLh1EWHc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3905606A320
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 23:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLh1EWHc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB4471F00932;
	Mon, 30 Nov 2026 23:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796081107;
	bh=tsx0Sa2Up8LEdKg47LF2IirM0lRFMSQ5X6zuH8MJVwM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FLh1EWHc64knpbgndN/7tUh4aFgnQIilnJkjjzmX7j6lG0IS4eSw/YJYYrZGu+w56
	 34SBC7tvwjA8hXRRfFWPHnjd/HNCbv5PtJ+1xQ5pAa7LiRsOgLEt78WESbk0qBsgeg
	 NSl9LHiy5jjoxPtnsjI2pxo3DmTJFq9Qb802qLAeN4QsTbHIkbW/OMdBOggZHlWM8Q
	 OTBbmEiXTwuNxBp5ku0RY4WIyxBFQUsxnvlrcAaC/hoG8EkEkkY23vuNLIDYVOKFYe
	 BylKm1eKD4EcscC7dT4W80rUwgP//r0NmlqWael0gB2gqJ0guSNy00idX7m3fyBRQM
	 uRIP162AM4jKg==
Message-ID: <sashiko-outbox-242224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 0/9] blk: honor isolcpus configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Tomlin" <atomlin@atomlin.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261130212830.373057-1-atomlin@atomlin.com>
References: <20261130212830.373057-1-atomlin@atomlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 23:25:06 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 9-patch series:

- Patches 1-5 and 7-9: no issues found.
- Patch 6 ("virtio-fs: honour isolcpus=3Dmanaged_irq in queue mapping"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130212830.3730=
57-1-atomlin@atomlin.com
