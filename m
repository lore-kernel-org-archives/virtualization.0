Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516754;
	b=O8s/oZb85+v9v7qf18DFDewkBUcpAwV/ZJK28wUrxNYSKgM7XTKb0bAc/L66pXP9ofTV
	 lEcXExzQKEQ2ANxFtz1urZEy37XW3s4cfTaIFcyEJZSPG69wQ/yjcNBWf2qLIqZ2GqS01
	 fZ3d2RTErH9bgwdF2j1gwrR+3VNYfAgM2ONBzK4buW7E9tKczZX9MxCWvSOGvbrL+gAWf
	 BPJJ73+Ewd5yaCu9sv+LAFWFA9pORaT8njbdNdUXeE8A6ry2k4sZKcmoWjyJfJ+dpq/4Z
	 sDt6+y8ceYtf6Dr6o/asicIKcshbod0vXC5Mx3NjLzM/pV9ZFkuTD0FX270EFLZfgPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516754;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UJovk4lNWQppg3DdsYGSw+wovdBz1H/z7cpIYU7D2hg=;
	b=fX2pgo//UE07JpQbWKxSQHr7EMKubT3nQMhzSU/Ctn1AC9kF6tYRDIZ3UE4i189sR5r3
	 fBcaZdO343gMjldi9XpnXoDXnPBeeAA8svBFoGbW7mZ18yvyqytnIhkvmEONbzjwliVj/
	 7WypjcnJWparWCMK9QU2/OcHH3TPtnwc2J28/68v6CILuxLhsB9LBOjpa+LKIivEJgNF8
	 Y9dKxAGCl26+alw6G61ZKCpXujeA0aH3ls749foN91TOKJxIoSsP0Sf/Ddw3HcWJM3Ij8
	 RsyQVGsVwasyDmjs89OFJ+eO7kETC/gMwM+bci0aNDIWTheAeQ0wcQ/k6gwq5zCUfag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=D5OGWU41;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BC87606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 14:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=D5OGWU41
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=D5OGWU41JpOl+SnzUYT6D+31dk4gd+xcxNpLQmzYea1P4gPIrHpU9ZSl6RR/G/hcwNnjRdEtNCWmh
	 J4hZgbdIEyKuWckM7mK+GkxXsJHmVIRZWAhn1N8WCskE86ebWGB/MeX/8+E8JWxcbk+Si7y2z0crKH
	 klZGg2JUSFtgxVKc=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b23edcc3e0-bdd63;
	Thu, 17 Dec 2026 22:12:29 +0800 (CST)
X-RM-TRANSID:2ee86b23edcc3e0-bdd63
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b23edc5a8f-b7705;
	Thu, 17 Dec 2026 22:12:29 +0800 (CST)
X-RM-TRANSID:2ee76b23edc5a8f-b7705
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: David Laight <david.laight.linux@gmail.com>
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
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX packets like sendmsg()
Date: Thu, 17 Dec 2026 06:12:21 -0800
Message-ID: <20261217141222.17182-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217103206.556b7e76@pumpkin>
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com> <20261217103206.556b7e76@pumpkin>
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

On Thu, 17 Dec 2026 10:32:06 +0000, David Laight wrote:
> There is no point using unlikely() there.

Right, dropped in v3. Thanks.


