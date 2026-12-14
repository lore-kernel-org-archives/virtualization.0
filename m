Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234559;
	b=MiyDQgEfjCwBdx3uf0W2lHPji5U+CMr/1iDNi3G+FA5Ad4sjsJdAFFZ4sJSQVKkLBWpq
	 OOtrj4Oj73VCJBzDCGSPKeF4QAL+HDOp54r0AZmV5ZF3zeOJ4//c+sRUc6A4EcF/Fv/3c
	 PLRhyZlTO52YUSwcnWC9ehNHxh7Y3rhYOJ6qwZ2i1EpgLO2WOnlHedxHYbSEJnkZHqbXp
	 m2rsTPuYykfTA5dEJu6cpb68GdIKQF0C+tetBHq5m4IHjDnB3+1q8IYoRfkjYcMwrMhoo
	 eyXmT6pN0dblCGwi4cJjLVftpIdJVZ/+XnWZB5RVQ7FIlntatX52y16E65n3mZ7Y5bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234559;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TswxJzizWxPBXAqVWseQSH92eXTIjtsCheZDijmReFA=;
	b=UzvFbiKPX5rz7sCTjYe3zqsArTg/h3OSzG86EGpYybnZEFwMIVykOKsquAE7p97+s5ZT
	 Ea74u2SDMEphAQrB25iGodNrl2tC9UdztN1dAKJeVCkG6wk3bBPNkaUJQLjzW7lIBYVP2
	 PKoR6R3qQNNhJCyLkl9hFPxWO2bCm41tmH5t0ctw0hD0rvq00lVKd+qLG/iHSOhxGu39L
	 hOZ8XjYh8/jcHt0RlUL8PpOTBPi1uozgQBl5t+qTdbZHpGb+NmZxJTUmCjgz6U+Qss2qq
	 N/N/an+GN6pAa9nEoq0VH1B+7WXEOT0Bvq9FNwSYup12lwBeeHZumxCjVy8emUre/bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=U48conWN;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99B42606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B42606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=U48conWN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=U48conWNIQrUmp9nEV22gh73ew4M+dZZ07u6J6Mds/FvoQZbebrm1eNRifAiHqXhVqRVuY8zONZD0
	 Rc/m0fETbrLZQCuaHvxSuFHLrIKHh/07863q2eUZ0h8MWNc82lye045ZmYRpCb3pKklapifFlCkXI9
	 LCozsNnc3dyLTQtY=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b1f9f79efc-f6881;
	Mon, 14 Dec 2026 15:49:15 +0800 (CST)
X-RM-TRANSID:2ee56b1f9f79efc-f6881
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b1f9f70114-2434b;
	Mon, 14 Dec 2026 15:49:15 +0800 (CST)
X-RM-TRANSID:2ee86b1f9f70114-2434b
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
Subject: Re: [PATCH net 0/2] virtio_net: restore the receive filters on resume
Date: Sun, 13 Dec 2026 23:49:04 -0800
Message-ID: <20261214074905.4539-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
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

This was replaced by v2, and v3 follows:
https://lore.kernel.org/netdev/20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com/

pw-bot: changes-requested


