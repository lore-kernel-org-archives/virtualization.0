Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999568;
	b=fW71fhLOeX+t4+ZHcIpik9ddN433aeMLcgeGT7n0f5YlUjz7OnmLyMar3mtlSmLjWO1s
	 uhP6vrRn0zlcQJcmIQEw1MNBnGlRc4Tnlog37KI2eD1H6uwb7pQAE5X1CfqL+FP81nfSZ
	 MwdFFA/Jd0ZPrV4IizS/fSQG5PHFhM3R52lzFD4hv1ZDyyUN/wYpbFOMHyqq94XyGgC3C
	 /X/byj6ge8dKdJ7GPaE/AiulcFcGIswISgUZVJl1BItu5JSg9NT8RWbXR/fuvOyftuRnU
	 EHNkhFjafNugoSVCW2bIAndk4s9nAAxRxD9Rugf9jMJ3sCqA0hlI7HBIX9le+amrvmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999568;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZjNFZ02SoG2GZspfsklnd+wkRvLkWtClbrNgk/4vfIg=;
	b=CZz9G171v2wYqqxjPjfqYQMdiN9LZjkJKDCmh2AsUbsTaVDhuCb4DXMwqYCzw4tAdga7
	 BfhFQs44wSvPN79ywh+/2sFM7/1A+0QPWNCJHDYXSG27QtCYFSlmgnajBHWIiUjXtb6wu
	 6iU8smuTxaZekT4nUQOvtL8R9oV00e8DhMsns5gO6udw6m5hnYtHVyfsyYjYvqoapW6hz
	 OU9jX2/5111V2eP9kdbcFpHoWoWDqV3qQTDhy6+5eHHemxmOveoqpvFS+3QkqWw+BWkYK
	 bJGIC+ArwmHFsZxFoHKUIDYX0NsnjvsUeAJGzfmMos80t2XgxinJTJnk9iVZTNAUv/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="zlb/rkYC";
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71B00606A33C
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 14:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B00606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=zlb/rkYC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=zlb/rkYCZw/4i4gtHQ3aVHyuLQDFKOynrgWi9zzpskCV5KJZNn3M6RXSwaQ5kXZtGjdpDOYpXaStS
	 AG/51ndn9G1CiumVDN52TMpdJM9csqYsVhyiLXuDiSu0e2MjiZkDOSt3fMUhpg1PfFdtr38JXIN9cH
	 ARJLPINpx+czr/5o=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b1c098424d-246a7;
	Fri, 11 Dec 2026 22:32:38 +0800 (CST)
X-RM-TRANSID:2ee26b1c098424d-246a7
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b1c097621d-07263;
	Fri, 11 Dec 2026 22:32:37 +0800 (CST)
X-RM-TRANSID:2ee26b1c097621d-07263
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Eugenio Perez Martin <eperezma@redhat.com>
Cc: netdev@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] virtio_net: restore the receive filters on resume
Date: Fri, 11 Dec 2026 06:32:12 -0800
Message-ID: <20261211143216.5352-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAJaqyWfr1V21vrDMvur3sLeum=Jp7V87fikLAreGsJN-rveXcw@mail.gmail.com>
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com> <CAJaqyWfr1V21vrDMvur3sLeum=Jp7V87fikLAreGsJN-rveXcw@mail.gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 11, 2026 at 08:59:55AM +0100, Eugenio Perez Martin wrote:
> virtio-net needs to restore a lot of other features then: rx mode,
> guest offloads, coalescing... Do you want to also send a patch for
> them?

Yes, I will look at guest offloads and coalescing next, and at the RSS
configuration, and send them as a separate series once I have reproduced
each one. The rx mode is already sent again on resume since commit
123470748205 ("virtio_net: atomically disable rx mode work").

Thanks!


