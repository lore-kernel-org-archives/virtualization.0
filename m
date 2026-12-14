Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232199;
	b=lBeCzNw2JoCl6RFDeffvwrd55w/s8au+Iy255Dzd5UF6x1Q+E/34vpsVfdXJby8K3U2F
	 twZZm6sDfpN8w78ZkE7Le2GE8uKA5Yf5hQRAo32bnCZfOkcoWYtJUHIwUnMNKCmxb7KC0
	 v7pe0XqFjqqYxy91jMNq4XoB3BaVUSIMjDYZxbVhThehw9SSvakPMLy2p3QP6T3ksB2PE
	 gQrvgyYt+BAWEEeibTpk+nifXYpaGQEqm7mWdWHZNEpz/0yIfOOW0gbJvl4C+NhwfzDrA
	 WeGOw4V4HNsAGmJcN6k1+CZRVZWKC2GnjJN/TR41g/3SHApMmb4bmv6FRGf8RZAZHlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232199;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ReWEkgjNUkTshNJMQNI8y6rB8VsKYN5gIZ5tmla0JJ8=;
	b=IM+65GyhqXPZAsTB1HgV7UAlO7iI9SHWxtX63LR3S8rLDVdEoAtJad1aKcsBKH74B6Qb
	 1AeCV01r8n+CVg05Iv/sz/hg1fTHJSY+dtZiRS3DtxmzIfdJA4JkMiMdvYUDqNjqaIqoB
	 GJDNKoG5bRG/blTCdVVbk44IWszHLKaKxf/ZEzxX9hefxfdSI/dNHfB5q03TChFNiJ5mu
	 rsyDa2aDf0cWa1PfROPHclRhQWQBHeov6TAkKTRhL5xgP+PAIxYl137z56ysj6hEZD2Ph
	 mL50Y08ArLxvrBP8aZS/9+lgSEjtEfwtignbFVVM9xi+e74Nm7E7WmSkjsUSmCgnerg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=IrP3Cvv+;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58956606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58956606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=IrP3Cvv+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=IrP3Cvv+KoxM/WIr5f6DeH8XOYk89rxYE6zrRxcr3BgEkND/1GygPOcuMp/aPGUZBd2RDSMd+IzLL
	 R9L52ZJ3nENd1/YVwk+3UROkRAhzanBI6TfYwKWxNMtUKcehsG+n7A7LvZ86w6fIqgbisg0suNr3gr
	 4ZV69DHoRt34mq1E=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b1f963d6d6-fefb8;
	Mon, 14 Dec 2026 15:09:50 +0800 (CST)
X-RM-TRANSID:2ee96b1f963d6d6-fefb8
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b1f962925b-22429;
	Mon, 14 Dec 2026 15:09:50 +0800 (CST)
X-RM-TRANSID:2ee76b1f962925b-22429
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
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 0/3] virtio_net: restore the receive filters and XDP on resume
Date: Sun, 13 Dec 2026 23:09:26 -0800
Message-ID: <20261214070929.42151-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com>
References: <20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com>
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

Sashiko's review of patches 2 and 3 is right: the VLAN push does
nothing when 8021q.ko is not loaded, e.g. on a VLAN-filtering bridge
port (reproduced), and the kept XDP program leaks on some restore
failures. I'll send v3.

pw-bot: cr


