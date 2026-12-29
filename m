Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566679;
	b=G6kCDxR1XhscA6cjMl5odzrcbsf2pfyrf6kdOjQNqfu6vlkA8GbLi/oNNs35bCRZtXOZ
	 1hp2jNf1PUGcibl6dn6aQL8R0ZwbCHMWsbTHYiYoso+TdR1yZfkgojydkoOAQ8lf6MxGT
	 YzfDZuoioY5h4nTOjry1HIJ97Jcc3JoI3HRvtfBClbB6M1BGGbiTP0TdMsX7slXKGwQrT
	 r3E1NzFFU4PVFGMoAwfEivKPtTdqJAVNMhWuhghe6ddSoV3aKGZTv2Bshk3jOWDSmiRbn
	 O6ZPlvWi+gHlHzsv3zaeX9aKmLKA6IOX0rdpy/0lNNO2pM5jErm96vo7K1y4VET6Jew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vCnesE0I8bXZii2cEj2q3ty99vZ2vC8VSkxxpJwah3k=;
	b=zgnu+8kCqLPLvRV7gmdrvnKYnm0QGhtncvEmW1olokJF+MUz+14W31fc6AQGfcYYU3Jz
	 PU7vOkpemqraKMk3dodXznRq49sJG85b5TRPDQuDPrWUZA1grdWgsay/ZjIvS+0v4TlGC
	 JiwnWhfIGJtNmTx795ONj3SC0zVthPgb1rjhouURsiV5ZFJH/pXg/Y5bUOqD/6j2LKSRB
	 YadE4HoG+YKo9C6gWMP9JsNyWAXzr+a8iV0GxY9EpS0Ej0eK0kzVFfyedTMJLJngcSvJc
	 ZZmCY0H/kmQX5nvXaUIvr74jbW+MCwpzaekJXKL3RnpvOeX+OJoen5GiFLiHLRwnKDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVj7cIeE;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D566A606A682
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 17:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D566A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVj7cIeE
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso15293535e9.3
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 09:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566677; x=1799171477; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCnesE0I8bXZii2cEj2q3ty99vZ2vC8VSkxxpJwah3k=;
        b=FVj7cIeE0OVhDBqwEk9NFii891nereZ1t3GpSRKhPClIee6ag4XU68GKPROPKyxpj2
         ZheeQ5waopTKGwmv0jFnqFBEaP+q+Sr0DS+3+gdo43cvSSePK/VBOrJk3D2d8tjofhxf
         vY4YbV9T0bfgz/wfNr4EowmETRGwOr3+1L1BmWZtRv83IDnF0ksE+thbjw4gQ8zCN2kM
         9OiCMT2ePM+5OwvgwgT00jEA6ogfqFow/LANbrvjJlfGRQdtwNwUYbMh0kF1MZX59PF6
         7zFL0P0P9y1TF99SCbYiKtNt7BTAaOVXRog8ziHKYJEz6GBuvBpU5FIeVy3fmbvOvKP8
         oD0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566677; x=1799171477;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vCnesE0I8bXZii2cEj2q3ty99vZ2vC8VSkxxpJwah3k=;
        b=jZFkIgiYFNOKimV0gkOPBw8kmHtCoVgXG+JAJk+H+kPskVMM6T4jVn9GzZZIUFz7kN
         FjnDrKemaIF8XbblqhqT7/4yN30rXpKBJEERYPnPJQcHFYb8oPKdTjK5YdOIEswOIWxV
         UNO/UxJdhUHg1KCQqm4Z9cb2WVFJMX4vM1uoz7LwAm7BdfCQvn0j6ahNwp6xMzxlzqJY
         FNtxYCTsQEqrosUMAl5spH2ZQlupbJI5mcY7js2RXAqRN6ePU0feUALn3QgGEUI0TAAg
         mnNhXd5HPoSlFzGekwad64xckOkKbU+8jAivAAoVCdWeWoM8bDgUs0UG72rqsrx4c/tR
         u13w==
X-Forwarded-Encrypted: i=1; AL+hErFiR6GgmxHWZZkyReEYF5xu066FmVw6FNRZP5aXTCET7hkYrUTVOszCJWsyHHQnFfQoKN8ShQm+oRPLyXrtxQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEMBjK/BjcxP8HNOQzhRMHqjJkmfUdkisjB9fcTK92DPztIkAj1
	ylL3ZTwWvkSD3TQcuxgKt+7bYYPlLlqxn1DdaFZ6Gd1mO5LU/u4O0X00
X-Gm-Gg: AZFdTZcJgOLCFawqhRsE7uyIMNwr0xmJ/3uxbYz7VDUM6m8/mfQB4Vcw+TWHCvVE2AO
	Q0EKUwGFRsUYX7E3iXZKL2BEcZMv3IEkqBr3n1V7v2JHOn+UP2+AAsBdDy91Gko3yPSfX79wuK2
	cj3io79vbpk2w8C/2rW8I9CveNHbgYBprrQn90yJvO2QZcxvMTBCIhUQ5OF9BSCNBYBXkYUw8zu
	Tm4mosuP2zHe4f05qPi3qZMjRubGVv0Ptwso7aWFZX/MR2v+CIWQP+Ol0CUIInB+7uJuxTtx3gc
	ANfX6xZLQwa7NhLqQwDoc1LOq7LW2D9ef4fGWYAtr6+1PJ0QD2t2mIGKf9/KkQDAcVg7vFjiOhX
	GK9YO1CzDidMlsxRaND0QXA/ODF4DYGoJEbGWes7ixAHPrjFB0/z08NGPiGtUDGErcmSFHwOsu+
	Ea2+pWuiBQwenQbL0w9J32s4XJa9V1TyAMvV0EEurqOxbraTCMt41RwchauIMrkGQ5e4FPUSCa9
	iRpHFP/S5vojbwLEXvLFLP7+grw5WT598icvSCaQqFfPtivIBNTvIGcVT01XwvQ4nEGEfVo5qJ9
	id2nCxuPFIkM7fZkP4QjbzlQA2YC6gQQ50BaE5nlrCxw9zB2lIS6C032fowZvQA0lZpLDg==
X-Received: by 2002:a05:600c:4151:b0:4bd:cd1e:1ab0 with SMTP id 5b1f17b1804b1-4bdcf89aebfmr273219125e9.14.1798566676986;
        Tue, 29 Dec 2026 09:51:16 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm13267393f8f.22.2026.12.29.09.51.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:51:16 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v2 0/2] virtio_net: fix XDP send queue selection
Date: Tue, 29 Dec 2026 20:47:52 +0300
Message-ID: <20261229175058.577998-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Patch 1 stops virtio_net from counting dedicated XDP queues on devices
that offer VIRTIO_NET_F_RSS without VIRTIO_NET_F_MQ, where queues cannot
be added. Patch 2 is the v1 fix, which depends on that count being right.

Changes in v2:
- New patch 1, for the RSS without MQ case (Jiaming Fan)

  virtio_net: do not count XDP queues without VIRTIO_NET_F_MQ
  virtio_net: fix out-of-bounds send queue index for XDP

