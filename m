Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832816;
	b=Tai2+gAkPUaR4dOw4rTEP0OZ0C35wFfZigcAO24GXwkfPxg2Hh4KqbRsknLUMA9T0Z8/
	 kFwjmsWGtNW7CV5AsHKs6NglObGoJIiWWqb1Wy7HTdpaI1kH80984An4In2cisGc+Q9Fu
	 NkQbJ4iXPSAT7DR+Kr+YCMrVrUF0DiYJcJrWklLiE588PhXc2e/DIrzUzMepVw6PcP63N
	 L2dJarzQgenZbbCPHV8KHhieAGGZtEqn/iwtiBhzL1ybHaTWTkGAFCXrXWPFgw7TTzn6I
	 3c+9PeXA8TuQ8BSjD8c86IpyeLBYOXMPp2WqXDK/UmTKu2+fzbRUBxCQ8fQt3XyZrTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9KDC/GPyzuPMH/dR8w+KMP/qUE9KE4le/QS4t0JTARc=;
	b=h8/LFYQpyUq70BqXqsTfT8dtzQ2Rg0S1p89w8iCumUkHNAImsujFnUbA0q+i0FnniN2D
	 1MJkuZSV+lZtct41bDboHuv88zdPLsEl4h8X/rKHpvoPgtkKFH/Pq9IKUSproW8mMlL6z
	 hFq01/X8xWJ/hJaEXMZkNg9bX4WyFfghrBqI3zbonS9D7HdtqBq0drkTTsxWBq6e5gUUS
	 stfLJVxL8FZzy9V31jHqPYwUDgJW6iKSfPfY4uS1VKd7NtGX/eBbW7pT6neq3C1DmM23W
	 8mt9S7tBUBUo+tqvwzFcNj890ZTM0koyK7zGYIxE/2ih2FZ8EKmDSKwWqCYHMXs/5zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYxBnol+;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE70A606A68E
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 19:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE70A606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYxBnol+
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3c3cd0337c5so55253841fa.2
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 11:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832814; x=1799437614; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9KDC/GPyzuPMH/dR8w+KMP/qUE9KE4le/QS4t0JTARc=;
        b=lYxBnol+UgCAXVE7L1iQqbZWxTdYbsN8FyaKjB2b2rdOzZ3Nt2GXy+EssXaZ00fg4i
         NZl95FlDsoJtugZY1qIw4VpXyZklzssgMvOa/UtqhPlBhoJzeWegBdukkdNSgUR8N04a
         VUjwDT1/mvJUlS9Z2EsLVkb3eknwaVCXCGZ9vmznHZt2Lr2jcRmLySiGh4yd8/FEuaol
         lm7Iwrc62QNNwDj0qrigmAV6P1Vz756WcmgBG824VyzDhgTNkTVo1uuo1v4fwnhzSVE5
         txOo/6pZWd2K6wjE9O9vfYXWe7BNzh0BDXtWkwDYSDCMNKjLRl4NxcVAlWYRDxmvgUrm
         Klyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832814; x=1799437614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9KDC/GPyzuPMH/dR8w+KMP/qUE9KE4le/QS4t0JTARc=;
        b=XGbHLp6di+XjYl6h7HLUkFEhAlic9XWM707ELXNYCHYXYTdlEa1TOu/h5/LZ5b1NnY
         v+OlfQCCKxrM2zfq3cFiuWyG5FhAXTzhVv707x7kHG//OzocT647VxOw7GCkiO4+0IOh
         tnzhod0BmFgVDqRcakW0zx9/k5FHP2MSkxTwXpYo87tSJriJMTJPdpaaezZcxui6DJUN
         uAk0bRDiXTGJZdnXmVgynIup8mHFar/D0ol41Lc+HVGTqfUmbt0brbL5dMlUA1FarIC8
         hEF74gdBsJkU5d87sbY5KUU+LcTqbDJhT4ZESJT3YR1ewQwlB9pLu96Ifd3ipsBDWaCh
         Ryew==
X-Forwarded-Encrypted: i=1; AL+hErExMnBaWXXeSRcsAJ4ZfsYf/9s76foxvzWsZe6PEvDSWOdDbMtKtmP0v4npjkahiWUSd+5b+dPqL2S795beuA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGz7Ac+H8HXzieDhvvCacnz79VbpGmctjBCfxofQvwIMUPQOUs9
	hrHlZ2ZQm/hESIIw6ZBAbPCrU+bYba+NSiD7iRfWkE6jltll1S79/k88
X-Gm-Gg: AZFdTZeOVtNAegBelsWe2q0QfYqlWi4sLiFST3Dkf29lvsAMAf9MtGsN7BAwhAXw3ov
	VxIwxueel1xCxppC19lbZ54dM+aeSn6pJ+z23diJ0QkbiNFPeeUjWHWrx5icK0KkM2CcjzkDQ9u
	nvUNAvsBH8WkIY2E41lPXobB6BFTBvq+GjqmLkD9JtII1Q3sYfBdeUvprQ40FQQs55xHctn9pHZ
	cVP30gr3XYTJ9VClDLbyA5zslchc469Bo79WNYzGqPapXIT+NJsi/PWSvlenDpfKYht5ViRwiBT
	BFOkSuCuAJLfLzxF9IU5bnE2wMKL+1spxM2hic55zkCc8Jv1gdMDtDytodUyKgrlGueECe178LR
	lUg7xgDabml17jubWUGFVGdlrxwgWHtTkWccYNXRJCsYYzDU97IoZLQ9uYO0R8DycMktHpq5mcs
	aKq+zh/0yelfzFBgHHyPXq1K/+zWC7RgMS2kkIjXUtX8PKDmGTmk832T26r+Ut3bhOnhbyZq0Jr
	YyKsGDpqwaqT+66+qwAnXTLgfK1oeYjme7EEAr3EIsMJ+qvCb/+0pFEshhZ6heh62UBU/ObF5D5
	9J4O1LvbCJR+L9qfzwWrlQdFQyjcVypoku6H7C+XVV1Rf13wjuPtPyaYB6OthttJJrBP+IF/0Vz
	8tDlV8sBUO/MYCoTDEhM1zwUWGXCBvSLDkd0QfH382QZgs/1SfuiKNcYj8/gnbsHfqzw=
X-Received: by 2002:a05:6512:61ac:b0:5c3:1d67:4091 with SMTP id 2adb3069b0e04-5c5a3d075f0mr7309607e87.29.1798832813670;
        Fri, 01 Jan 2027 11:46:53 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:53 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 2/8] net: add NETDEV_XSK_POOL_DISABLE notification
Date: Fri,  1 Jan 2027 21:45:32 +0200
Message-ID: <20270101194538.934666-3-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

Consumers of driver's (tun in this case) XSK descriptors (vhost for
example) can retain references to them outside of the driver's own
queues. These references need to be removed before the pool itself
can be removed.

Add a NETDEV_XSK_POOL_DISABLE notification that will notify consumers
that pool is being torn down.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---
 include/linux/netdevice.h | 1 +
 net/core/dev.c            | 2 +-
 net/core/lock_debug.c     | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index eb88ffa82033..7db4be61e3d3 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3303,6 +3303,7 @@ enum netdev_cmd {
 	NETDEV_OFFLOAD_XSTATS_REPORT_USED,
 	NETDEV_OFFLOAD_XSTATS_REPORT_DELTA,
 	NETDEV_XDP_FEAT_CHANGE,
+	NETDEV_XSK_POOL_DISABLE,
 };
 const char *netdev_cmd_to_name(enum netdev_cmd cmd);
 
diff --git a/net/core/dev.c b/net/core/dev.c
index 9d08c3a33600..cde80cda62d2 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -1938,7 +1938,7 @@ const char *netdev_cmd_to_name(enum netdev_cmd cmd)
 	N(SVLAN_FILTER_PUSH_INFO) N(SVLAN_FILTER_DROP_INFO)
 	N(PRE_CHANGEADDR) N(OFFLOAD_XSTATS_ENABLE) N(OFFLOAD_XSTATS_DISABLE)
 	N(OFFLOAD_XSTATS_REPORT_USED) N(OFFLOAD_XSTATS_REPORT_DELTA)
-	N(XDP_FEAT_CHANGE)
+	N(XDP_FEAT_CHANGE) N(XSK_POOL_DISABLE)
 	}
 #undef N
 	return "UNKNOWN_NETDEV_EVENT";
diff --git a/net/core/lock_debug.c b/net/core/lock_debug.c
index abc4c00728b1..eff647e23904 100644
--- a/net/core/lock_debug.c
+++ b/net/core/lock_debug.c
@@ -61,6 +61,7 @@ int netdev_debug_event(struct notifier_block *nb, unsigned long event,
 	case NETDEV_OFFLOAD_XSTATS_DISABLE:
 	case NETDEV_OFFLOAD_XSTATS_REPORT_USED:
 	case NETDEV_OFFLOAD_XSTATS_REPORT_DELTA:
+	case NETDEV_XSK_POOL_DISABLE:
 		ASSERT_RTNL();
 		break;
 
-- 
2.43.0

