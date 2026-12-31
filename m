Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746853;
	b=F1E1nEEDsH9prhMk+rBHFHQSGtp/iGgyr7vIOufwDeU+/GzAW6hYxIVPKcXiclbYj3DF
	 z6oTLwPoQ5aUAGwsqu8Fn6mB7ILJ8QIhbQI8c3dGwbr9hEOnNgQ47YBy6erWQ9MCO1Mjo
	 rtyXqSJ+oeWruv1EbxN09YK+5DCLvVogoPfg/taZnPQyaosDQ5q1EnZgyIYXHLL3u823v
	 6oHj7X09r7YFxpuwH8/axOH4+JRMc725YKeSSOwjrz/iTdL/SJMezX6eqkVNfBephSi8O
	 YKjPB/hq1fZKLhm80oe+DYCTTuMjp3ss4JmLV7ZKlVpzCmqwY9zLA/BsLWoLRYKdzbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zcRJsl9NhB7HXPkNe2nBjprWyGAiHXlgQTcfxq0D6z0=;
	b=GwUIyPzuwha6qZs+xKw27nvxZTLPtN8VsgnYdjlOiIRN0/rZCr5h/Pq1Lc4NXqoMxq6K
	 Gm3SrpI76wQiPhKOnXGPPKjfU/EWp+ihCeaB6TvxDgZjphratO62EqzXX2010o5w7dHkB
	 oC1tntMPMmGPdNbYeMuEj8X44vQVwxju6XH5eaE2/GTbo3mFY1GW6YG8RGWxO7X46TxSE
	 1tEeNXNkPSG8IbIll09L+0QpKGMd30KoycclBhVBdu9eq8b5lcPS+5DbI2JQ1/tflnLSV
	 O6o2McWwvw8aLYHdVAbsnPtC3tGsqGVPdrDHUGffZ1GUUPJrc+JjfmarILt5RMRB2Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nneu+9m1;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3828606A684
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 19:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3828606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nneu+9m1
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso5120314f8f.2
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 11:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746851; x=1799351651; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zcRJsl9NhB7HXPkNe2nBjprWyGAiHXlgQTcfxq0D6z0=;
        b=nneu+9m1bvi/bgQ00Q+HrRSL58BKUHmI70cX464V5AE7G5axKfhEVSSYvSAulnGJCM
         9AA2Fln9r9SyeOIHEC/nE6At8Uh60O8ohUJ4/xf9n2q0q1UiSq2rG5/0gTeBsdl2mv74
         HC5N09rfjACc5h71zMW2XXbD+cfFVLvgoygGPo8kmFBkYOf9xFqw1jpF70kH4PoZTnbE
         tp6OCJi78SiZuQuekHionB4T9NBUw28AT0M7a4/M0XRko3INC2rkCG60f5Gm9h6A6ZE3
         Sr6dqatcclqxFyE5talreuOR3FPvjd6RNyvv54R2wL7QIYtJl/Y+uC5iPVyj+ZDpwoIx
         Ug8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746851; x=1799351651;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zcRJsl9NhB7HXPkNe2nBjprWyGAiHXlgQTcfxq0D6z0=;
        b=B8DLZP15QO2+wcxSa4xDA4uUsue4FKE/XMICgvrniOGHmV956flRsPruu/8LCPmV41
         TJk3PvL58VfUQ/y4rWAeOpjM/Mfiz7EJxsomoAMLjdpnTdaCNFjtsRGA2TpPsXjiPelR
         c3tn08ATYlzQWx83/oOSbXhKjR5miedGJUnowdN7ZRFRnswwBp7egBgWEnQPJ/yqYEoV
         ixV2N/SCqEcfNIB6zcJvMdDU1+PoKLNoSgt6rfFalNyoFhupNNAMwr4RzlFN1VzHw8jq
         3tSmhujQABIjaam46evncF39jkDFpdhd7NS+YbxQdIsAs5IQWp48ocX7HPSXbU6NoucC
         FBYg==
X-Forwarded-Encrypted: i=1; AL+hErH46jf7rq89xahvAV3dspHGvyjMlNvHbhE38HC25iO9hsLfqK7hKn9oH70fEsXhKqe8VeZIFjU2wxVVszxUKA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGnrNudWtbmIMys8M6E92GPwfGoGCx9A2DeM7h6mX9feTigJrwS
	+JFtagfrvFpHWAy7W7PLb1g6msnUfKJMvw+5iR/sm761PPr/hF7a920a
X-Gm-Gg: AZFdTZdqBd2NlCBNe+tnWCXaEur/Bmmk5NifwqV8MSSxKL2wfZUIUWG4srasv8zjOy+
	s/Df51zwfTNK1WBCefUL7lLxHLp3lum9LZzoBkh5kGUCJE6epcFoBV/I0E3NYfP44ClSVrXGkI+
	hmH9ZkfZ/zRjnVJSXZB/zJVurqjXGJx/T5k3/9+oaJwlUNnSUVsExprSl8XwE4yXHt/kiba1AEO
	826KMH8ZbgDZCCXvO+OYTOLt9vqYlEOOrP5smjDdLMPH7WtVvK0FSMPgmRMX1cKdDeuiv5B8kWo
	A/8i0RWml5bcqaN/riBUzMhAaRCvdos00h1idc72s0M2hvexrZwdMxQ5e/N7bFeNWdMC9rWLdzN
	fuXOkRHuXRhorRElWpuvRY5TnDLsRZ35+ubc3LXX9ok2GpTiNjyfRR/q6tQ09mEZ5q3IPn5Gi50
	kDdsI0gRH66/mqf8lY4khMI4NOw70A+z2hu1UTyAJ43YCxC/WFzuzkp+D4+F9R3IyR463fj6bvU
	lKLg3MCTQKIEFwt9t08ARdJ0ZmdggOgHHykuzSY4g6F5BN5gsHF+MdBYNvOe6E3thuWZ/pP1XAn
	dEFUJ7FhSE4VLwcaPXdvqGQIv758Dg2+3tSKhyWqIC7rrUkGUCcBceXAU0TCSKmMjj8SCHU=
X-Received: by 2002:a05:6000:2601:b0:4f1:440d:fb96 with SMTP id ffacd0b85a97d-4f1440dfc96mr41826466f8f.44.1798746851141;
        Thu, 31 Dec 2026 11:54:11 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm62134010f8f.13.2026.12.31.11.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:54:10 -0800 (PST)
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
Subject: [PATCH net v3 0/3] virtio_net: fix XDP send queue selection
Date: Thu, 31 Dec 2026 22:51:51 +0300
Message-ID: <20261231195354.463712-1-omermetekaya0@gmail.com>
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

Fixes for XDP using the wrong send queues.

Patch 1 makes changing the number of queues work for devices that offer
VIRTIO_NET_F_RSS but not VIRTIO_NET_F_MQ, instead of silently doing
nothing. Patch 2 gives the XDP queues back on suspend. Patch 3 fixes an
out of bounds access when there are not enough queues for XDP. It relies
on xdp_queue_pairs being right, so patches 1 and 2 should be backported
with it.

Changes in v3:
- Patch 1: fix the root cause in virtnet_set_queues(), so that ethtool -L
  works as well
- Patch 2: new
- Patch 3: no code change
v2: https://lore.kernel.org/netdev/20261229175058.577998-1-omermetekaya0@gmail.com/
v1: https://lore.kernel.org/netdev/20261228145343.299794-1-omermetekaya0@gmail.com/

  virtio_net: set the number of queues without VIRTIO_NET_F_MQ
  virtio_net: release the XDP queues on suspend
  virtio_net: fix out-of-bounds send queue index for XDP

