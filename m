Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516113;
	b=HrTIXzUF/uF/Q7PfXR6oM2IWisB10AGbLflcUNzq08V4aS/+tSwiGekOyad1nBqzDZAV
	 1qRQbYABXoT8wsCpqRnvN4AFy+QXGuROlhUDCoLBbLzJAmVxAGpGPaMkAS1c87TOMXO2o
	 iAdsyy6ay96DQ8pEdtRFqtoQ7OrIzghWK88mMbpnf4i8XL4WRmOSd+1Ceee6Ji1BU1CEd
	 47eR3JJhPl3urMF/IRQ6Piq7qRllcJ1TVOqe+IXUaXIsuodfYeKeitMw7ZIBmSoqvdMId
	 5RULrl7YjH9kqoo9ZjGdIry7jujXVu+uNNH5HI9UHroUaUgshPC8pCJzDYXKwR1DFxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516113;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TKMsjclrOnvXeI7mb5+WuJUfJJg6i6mPLM/01HMv/LQ=;
	b=kxSGB5Gu91mfe1kD51dbAka+Oog9zP2fchyK69aSt/P1ldhyYItkSs9tpwmw1NP5eKG4
	 SCTN3AjvF40ugoek4gEZJolswGg3ndNUTCvVr23EXDPfB8nP6yEen2qQ3EiwNf6aUwh0j
	 D4srE/TzE6Rfpoo6cKjrhxwT5zXW9jCb6wKmIojZnSAQKAH8QK6SntDU/WPl432vzmMa/
	 nU7T8dE75aQh/cGEqydi2AfEXs0qa25EKPfZoF7H7lE+PrWwgWcxczcLNbhbpFA6np9hN
	 uOxZixbJih7JrQsP10Okp80MiDr2ynMj6jV2ilBzgNXIQ7o033nhDfuDx1bj7hTuuuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=AK3WRCtH;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED223606A323
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 14:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED223606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=AK3WRCtH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=AK3WRCtHIZeOdBfLiq7o4yUG6reYnQC26W/VLAZZ7CUx4CNmrwWamlxXIa52lzBk78L+eL4sB39ni
	 Kt5z+JwJCsgmKqfdsv85Aoe0Xfsf2BNwzeBXPQj7u/bVAIBu5MUmfD4nCklT6SwMo3VAam0b+I9JKy
	 8bfrTEw6lG6P72C0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b23eb450e5-f9f96;
	Thu, 17 Dec 2026 22:01:41 +0800 (CST)
X-RM-TRANSID:2ee16b23eb450e5-f9f96
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b23eb3b38d-06762;
	Thu, 17 Dec 2026 22:01:41 +0800 (CST)
X-RM-TRANSID:2ee26b23eb3b38d-06762
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Paolo Abeni <pabeni@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Laight <david.laight.linux@gmail.com>
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX packets like sendmsg()
Date: Thu, 17 Dec 2026 06:01:30 -0800
Message-ID: <20261217140132.17111-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f1ebbb11-0556-4a83-882c-b5890ce097a2@redhat.com>
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com> <willemb.1b75332dc151b@google.com> <f1ebbb11-0556-4a83-882c-b5890ce097a2@redhat.com>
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

On 12/17/26 10:31, Paolo Abeni wrote:
> this looks like net-next material, am I correct?

Yes, I will send v3 to net-next.

> Also sashiko noted a potential behavior change/regression:
>
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com
>
> which looks avoidable.

Agreed. v3 keeps the existing -ENOMEM handling, so only -EINVAL and
-EFAULT from vhost_net_build_xdp() change behaviour.

pw-bot: cr


