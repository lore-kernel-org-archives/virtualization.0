Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880865;
	b=KVJ2t7AHWv6tzsr6Z24PDtsIGYVvwXXt+AGQ9LDo8t8ADbAEknvpTU1P6l+CdqjHzv9+
	 4hZOZRHAJoN0OtynqXPHlalncTECi82xBKE+jDaIy1fR9PRRjawrfAzEXSygrC9lX0iOp
	 GTjvFklGq2HLIezVYNdAhjcm+jBtXnOtSmzjVPn02FmEC+I4c7CgEDZFgbHypxF1DgFd3
	 /GYY6+D6qZsJBdS8nVKW61fmgJD4jCLWGwCs0qEYeIaS+4tnQqr46CfXuw9hjqcdChQcm
	 s5AtFMw7IFT7Gd4c/nWUcA6lJuqdKI0mdf+sMn9zRS/2o5rZ0Ozetvk+MJ9xmhMOSoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880865;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BCTDjMDoQw+XRXCClwLZnEc0W+xuHNJTb7X+76UT6p4=;
	b=W0GHEMUZAY1gpRqKNobt2A79KNxFlj8B00UygHBRiEAmuv4YhD0HIcihq5iL1/LQU7uO
	 rmWl33+b4VooS7fLkSbhC2xq7PPvQlCmFe6J4JkSiMwexblnozfJKhdiPXsqRcmOu5pwV
	 BMMrLdUPX43oujEPW7iSTEx+EZlihNChS8HnxdlmPvESVhBe+/xYtmTA5wzemWdjdRayH
	 DRhfPwIs3eZj0H96qvQXH7Wqh5VZfWV8hGdLEPwsudWKDxuN4ESnuh+TVzL/ghqZfMa6K
	 dDg9aTiYbLLSC3CTXAwMG4EymKMqf/TCNAgX8udtrElKJ7kf6KHjZVHOs/on4Mj2dtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=N3nhrM6C;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33B23606A683
	for <virtualization@lists.linux.dev>; Sat,  2 Jan 2027 09:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B23606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=N3nhrM6C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=N3nhrM6CN/HiK4NO6CKq5TOKTGYTNdYZwwqJsNkN5+jupEHV7EsQedJu8dhxYFuaVFrSJsxNGt97X
	 z9VL/ZhJSCChw9NwX9DGc9L/SJcEGEi5xfIVd1G3lj8B8F06i6p/fgSAL5BtrWp5z5QFS1iZJK/YL/
	 qRzMxUf5VFJHd3cA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b38be5954f-db4d5;
	Sat, 02 Jan 2027 17:07:38 +0800 (CST)
X-RM-TRANSID:2ee26b38be5954f-db4d5
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b38be4fc48-358f8;
	Sat, 02 Jan 2027 17:07:38 +0800 (CST)
X-RM-TRANSID:2ee76b38be4fc48-358f8
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev
Subject: Re: [PATCH net] virtio_net: check for control command completion
Date: Sat,  2 Jan 2027 01:07:25 -0800
Message-ID: <20270102090727.142657-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230201004.2705650-1-harshit.m.mogalapalli@oracle.com>
References: <20261230201004.2705650-1-harshit.m.mogalapalli@oracle.com>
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

> Require a returned buffer before accepting VIRTIO_NET_OK.

The status belongs to the device until the buffer comes back, so the
driver shouldn't use it before that. From the code, it matters most for
the VIRTIO_NET_CTRL_STATS commands, where the driver goes on to parse a
reply that the device may not have finished writing.

Tested-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>


