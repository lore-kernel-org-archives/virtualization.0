Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581023;
	b=yDrJl1HvtLrXI4PUfb4oK5xz0KQusF0QdysYV7OLqFc8Wgdt4uPOj7kOZsNv5ag+XHX9
	 TSbFABZ4agzbkeJ1YBwjqEk6TeZvtd4teBapsrsv00+sQTvZyuPQtLr2eGX80G3Lj/AG0
	 O7IAXqgSd6+Fr3BpSRUZTMl2Z+47qsUxv3I0X7/juWH52wCh4ZGPYh310m4oXKE6W+dYa
	 ixEvDPdgAPdkukTXbEcQlVOPmGg0jaNXXVg5WMAWST5awaJTHQRZ8xU9bKew3uAuX/Iim
	 lM/0+HB2XCpbBeHersN0O/b+N5Z4u8cv+R6eqo73gfoohBifLjFJ+4mJWNt1g/uPt8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581023;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3KOyjmWzadSX0Ei6RDqW4qDkZD1wUCV+XcSKh7/V9lw=;
	b=f9J8qIMSI+q7TDXG6/gz6ZWb6nMHvvqVR6mp9R/llxB6WO4o7uo2cRrAiTqF9Yj6i6k3
	 iB4WTn5bvsKNa9a88oVfRu1QUFneCzH82laOvjedBHQDdKyAmGQi7serLmS0k37FnT/lM
	 8Mr7cHPC3H8wmmJx1MGp1XVUD70nvZDQpzhslRWDNgFOsN1HwJL5jC4ojQ/+GFT2+f+bf
	 0Yr4nWrqvEie3/Weu5486qNiqFkDR1dQ3pegU6GJmdomdSH2UL3lIoFATm2k0lU+whMHj
	 umEnFlCl/N/I4OXE9tzSpVCsGPs7F9+uLMeIaEKyT7uHt72GKB+Zcx/Cew9xkSUm+yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK3BGi0n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD04606A332;
	Fri, 18 Dec 2026 08:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK3BGi0n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 082311F000DB;
	Fri, 18 Dec 2026 08:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581022;
	bh=3KOyjmWzadSX0Ei6RDqW4qDkZD1wUCV+XcSKh7/V9lw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=OK3BGi0nUgyJCbGx6biF5yD5kb2rTZhICi8tQ9v40Pa3a1wjoek9Gi/ODSBfksV+9
	 OOnNLKjpv8YH2LZGo/+UaivwMhepJHz/vwxy3zSu/WDWOQmaVrTX29S/1AMgV31NAz
	 8ILXjxG3KKq9+A3OoXSTVEbzSLEuxEyV4v2yOcvNpat+eIJOskKHh/aEbQPmCWGEDm
	 8H61Bf50gBs+EDH3AHbTo31rFKsmxcGHPWBmj/FDcvGxKqb9WUtPdB9n/5THdK4xQ+
	 EWGL/fTtNNijKqWFBWK7MhdGIzcJKqCryIs6L6JQEJ2eUXw7B0pzv1dHVYK+vL6Rfd
	 wAdEeJpPEW7CQ==
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/2] rpmb: add a virtio RPMB device driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Haruka Kuze <harukak@zohomail.eu>
Cc: Jens Wiklander <jenswi@kernel.org>, 
 "Michael S . Tsirkin" <mst@redhat.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Sumit Garg <sumit.garg@kernel.org>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 Tomas Winkler <tomas.winkler@sandisk.com>, Ulf Hansson <ulfh@kernel.org>, 
 Harald Mommer <harald.mommer@oss.qualcomm.com>, 
 virtualization@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261030133000.24147-3-harukak@zohomail.eu>
References: <20261030133000.24147-1-harukak@zohomail.eu>
 <20261030133000.24147-3-harukak@zohomail.eu>
Date: Fri, 18 Dec 2026 13:33:24 +0530
Message-Id: <179758100449.13118.3976114235222238937.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1056; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=TvKg1+qy15r/RvlHcvNv7lXS0ODMAY83Gz5LyCoxonU=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVXlxmYZf8/vxNljcjP5dwffjucputsl5bFa/XTbJRz
 Mjcdry0o5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACYy/SYjw77sj9mVGXnH1vul
 xVpo2J9cc7D8HWNZ8EnteTZaR3s2FDEyLOC+KJb0eO7bjh4v8zmxCZ3zr/5syTaofRoTlG45i9G
 JAQA=
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> No driver exists for virtio-rpmb devices (virtio ID 28), so OP-TEE
> running in a guest can not use them.
> 
> This registers the virtio-rpmb devices found with the RPMB sub-system.
> Each request is done in one transfer on request queue, and for key
> programming and data writing a result read frame is appended so that
> the device can return the result.
> 
> These frames are copied since the caller's buffers are not always
> usable for DMA.
> 
> These frames follow the emmc definition, so that the device is
> registered as RPMB_TYPE_EMMC. The device has no identifier of own, so
> that a fixed dev_id is used for the key derivation for the device.

I don't think piggy bank on eMMC type for VIRTIO RPMB is the right thing
to do. Is there a real VIRTIO spec for RPMB yet? If there isn't then
propose for that one before.

VIRTIO RPMB should be agnostic to storage media specific RPMB frames, it
should work transparently whether underlying storage is eMMC, UFS, NVMe
etc.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
