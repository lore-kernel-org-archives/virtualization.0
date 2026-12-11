Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965198;
	b=TTC67jI//rbAaU4bAdZRr4CcgEqUGVK1bZ/yy26qZ+/LPcn890cJsNy00Pxv8TPDyXpx
	 t94+KBm2BF9Dg/wMWZEt32zDmKklW+86Ifeej5W80boBEY487GnoUikVInd6X6u8zjMLm
	 wEyhsumA5QUTRPg2N9uH/Iqm9uCXBx3yHAOcSWX0MgJMmdD67aG/OxG6PmbMk00x6/UA2
	 tKaPs1mhTkdphLNjmjYUV1rkJzfh8qtdXi4KmNJknvw7OyKhm104Q5bVbafmCsMBdzXKj
	 QWlN7i4oR8W4Ho1VnVRNNGCip64W/dWVhLGec+l9TMUDjaAFFH0vfX+SlY7MCjjMA0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965198;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=63RMAzDrWp7YKBpZjuiFusdsHXPzKP98rgnJpwkoEio=;
	b=xaWxiI/fugUQWj4wcTiyg5ZG9ksrT2kcrFRrnlrJ6XyMI5ZfIpAc+FT/G7X1x46HRTrn
	 LHQdNsEb11avKry5iFsLUkoc4KGSscNWebopNuqDN4pbKyW6CbfItj0iVPpnK9BAlK6Bm
	 rPoPMpEErFwqQ3W0SRuNIVc6kPypCvZ0ctEc1mh/RkZzwNTBhRUGMUI6nwkvqORPu2NBS
	 w6bFrwuBN4Vq0kdf5F5UIFKDOufnTZacowFkwjf07NA3UBfDbYBk7p+hxS8opmvnujYmS
	 v5TJBUKDtGyJ7bn5ha8LM6Xp7NARvmoRAPBM0Ip9TCHrdFD1+t0YInM1O9X57tGWwlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=gvbGhNg4;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D86C606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 04:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D86C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=gvbGhNg4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=gvbGhNg4yhEUB1p6fIuJZZgTC8aM51FUdfNJ3FBj1OL7BOkL1Oweg3IW8nehpFixJY+xopnBYFnHs
	 Te3YfdeB+eCiQ8/tI5A/9HEeAAtWt3SiTSnhia5MnB8TAcOIsPG43TuG6glTYT/V8amVZ/fjQf316Y
	 Yc69C2g5Epr8Ct8Y=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b1b83493a0-ae434;
	Fri, 11 Dec 2026 12:59:53 +0800 (CST)
X-RM-TRANSID:2ee66b1b83493a0-ae434
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b1b8337814-a4151;
	Fri, 11 Dec 2026 12:59:53 +0800 (CST)
X-RM-TRANSID:2ee76b1b8337814-a4151
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/2] virtio_net: restore the receive filters on resume
Date: Thu, 10 Dec 2026 20:59:30 -0800
Message-ID: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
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

A virtio_net interface can lose traffic after suspend/resume: the reset
puts the MAC address back to the default and empties the VLAN filter
table, and the driver doesn't set them again. Patch 1 restores the MAC
address, patch 2 the VLAN table.

Tested with s2idle on arm64 (TCG) and with S3 and hibernation on x86
(KVM), KASAN and lockdep on. Unicast ARP replies after resume, the same
in all three:

                            before   after
  new MAC, untagged          0/5      5/5
  default MAC, VLAN 100      0/5      5/5
  new MAC, VLAN 100          0/5      5/5

With vhost-net the device state is lost too, but packets bypass QEMU's
filter, so none are dropped. The virtio_net selftest passes.

The issues were found with the help of an AI coding assistant.

Haishuang Yan (2):
  virtio_net: restore the MAC address on resume
  virtio_net: restore the VLAN filter table on resume

 drivers/net/virtio_net.c | 76 ++++++++++++++++++++++++++--------------
 1 file changed, 50 insertions(+), 26 deletions(-)


base-commit: acd9eeed81f734009a5ef96724962f300a8ec525
-- 
2.43.0



