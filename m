Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257022;
	b=OAOYagtRDCQzyDoLR3GcgUbTQDtqWo1MqjX+2N92Kv3vnXjsuuRVQIOkYdHRnGRovS2g
	 hg1gLUUydu77p36tNsTgyv+DJ2moMikETaG3MTQq/CP2uZIIZas9kE/mKTGjilMYkZcyn
	 wjAQA7IhabhnQIhORs+LqifgmUwZYD8bmzXG2hnuZqRzqoo4VdMfAUOBUQWo/hrYjHGsN
	 ti+6esPb6eaGR/CLBOfis710mvW/UjE52d3tRg8d0kAeQ/RgmVoH2XtxUFFyZbAYEcyef
	 ZuPWKceoOAnlbZB26Ekrb2UhQHCezDq9xMCLfUOcMmxT2wcass0RACGHjeLZCiEHASQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257022;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mailer:X-Mutt-Fcc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=bl02VcFNKUqZKbL/a48JufB9BPh7X8MKnoj+8oAOJGY=;
	b=MG1gRlJYV9OwNJeEIbpPou09jCy2xR3MJQHoFC0lWzyX287uFutn10221A2i4QmaEfVu
	 FL1mkZFzDvyzLHhQhDOfJARSUD0K+LDlHSho+SEkah5wSTYzkRCP0xqrMGGrBTQ0nLtP2
	 FO0ekoIUP4cT3vBNr9DOYmSDT2c9uHx60tW8nOfuq6nbqoDGqpnnHBYLQ2risEz0dxO7w
	 rDWZWWX1/HjNTYweIoq4OOWQItwrgiGb2mYF4NUrLEgRc1a0J2MJ8wFftowIblSFiXHr3
	 XmLKw7Y5UamiByVdC+IIij/JzFwP22B6sJW9J/VNbELNdVkZ7oFbw6w0yCOPvAFiQ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D0al541O;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927FB606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 14:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D0al541O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797257020;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bl02VcFNKUqZKbL/a48JufB9BPh7X8MKnoj+8oAOJGY=;
	b=D0al541OinODI64HuIBn28J25nSZ1z9Mp3nVCvg8qugTpN5+OSfkv9BFZ7yC6cQuwu9all
	HonwR5E90wC0ekHGxxfwuB7Kibn47r7ThHN3yzuf1iPlGFGEwBQgWMWTqKJpUUw/zcdt+Q
	KFsXfkpsqDHMBz+DO8hVwjNYSoFuAIM=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-279-scqYm4xKNMS4pj8bF6d8CQ-1; Mon, 14 Dec 2026 14:03:38 +0000
X-MC-Unique: scqYm4xKNMS4pj8bF6d8CQ-1
X-Mimecast-MFC-AGG-ID: scqYm4xKNMS4pj8bF6d8CQ_1797257017
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4a7c864000eso1963349f8f.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:03:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257017; x=1797861817;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bl02VcFNKUqZKbL/a48JufB9BPh7X8MKnoj+8oAOJGY=;
        b=OA5lZUVtOGDIsJcOmSTGQYiooA1GY37Pof8ZTw9jg7UFN54IdfiQRiD4mscFrer5ff
         QdFQIgcOpu62WmCwHtAP8j/A99n9bii+R8GXBeX+4NJ06cE9fdOXgVHE07Xp7clELb8i
         DLyrSd2YHWguVadcadtgSOA8Gb75e6vJtJTgOfsL8RcFxw1MX3xAXGrYhfmIBv7Ofzhd
         IyWUrBuQxlyxNN9KakDt+E+YidAOGMae0bRy456WinDLvhYvEQxrhCyovvDaWeOqMcKb
         xKFCyv+peMPnBuwrOcFUJoekMNlxZfkiYXj5SFfpQZNWXLSaTS9Xe1iC0Yaa8d9qZ+DX
         /DaA==
X-Forwarded-Encrypted: i=1; AL+hErEBbe7WkJOJHaBvpnI59mzi48PraaLvtdvLvc0rTOn0n0NsmTytDOLSZCaLCHxiWFS1Ogo2waEdYDEWA2qT/Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z/h89KHhYn91E1KyUwJCbMw7MuuHbeF1VN3/ub9JvOfsDRrGD8F
	FUj0qoO0NnStSakXydnRwcHEt8w0tNX20cotcbsGcaPYGEGNaS0myScMPyilPWj3H1Vo+8mwmUs
	lmAo6B5gSctFXau/b2+LVs+KbJVShDFBvZCihha1FNw02USUw/qpLsPoIiipAkKmItlOS
X-Gm-Gg: AZFdTZdlNXB4VnehHczM3lQOIHGppQvwLG6oMqZ7UmlbGGQNAZ/8dBc0s6AlQb6ENkL
	8q1nwu/AdU93ALgnfeBkMGT6wnVkQ8lTzrieMnB3IIQ4+zKmut8a4wB9GXRT8iZcgyqFhE3PWvo
	MPxcJuG3N7O7IWXoPKXH9n/ARh8P6jN8vpFvE2/yMDkYv9EAdQSKi5lBytp+znfi6ppqcsQNDU3
	qZYS6lmBN4OcMXY8zJnufDRdeGoCvcMNhXdrpw6VyWX9tP1fWmVnFa/8jjUN9MABidm6c4iYDle
	H/44b8eYpi0+zW37aMq7RoB76D4uFLFnP8eYBCEqgtBjNy5SWyH75bj7R026ZtAet8dYuarmOEA
	Xy92beMPgDCmZHjItOgUDpefJ/HSluvy/cuGl9gNMNA==
X-Received: by 2002:a05:600c:620c:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bc368bd1b1mr96252695e9.22.1797257017215;
        Mon, 14 Dec 2026 06:03:37 -0800 (PST)
X-Received: by 2002:a05:600c:620c:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bc368bd1b1mr96251955e9.22.1797257016595;
        Mon, 14 Dec 2026 06:03:36 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aebf83sm253099305e9.4.2026.12.14.06.03.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:33 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:30 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>
Subject: [PATCH v12 11/11] mm: page_reporting: add flush parameter
Message-ID: <0c63d47c27e29b21b3511d7c516437a2fda517ab.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 8SKFcwW1JhVsZPZQMb8sGvFZQk0xdC7E-F8HU6Uu_Yo_1797257017
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Add a write-only module parameter named "flush" that triggers immediate
page reporting. Accept only the numeric value 1, request reporting and
flush the delayed work once. Userspace can repeat the write to request
more immediate reporting passes.

  echo 1 > /sys/module/page_reporting/parameters/flush

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 mm/page_reporting.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/mm/page_reporting.c b/mm/page_reporting.c
index 841dcd64777d1..31331df565c44 100644
--- a/mm/page_reporting.c
+++ b/mm/page_reporting.c
@@ -360,6 +360,36 @@ static void page_reporting_process(struct work_struct *work)
 static DEFINE_MUTEX(page_reporting_mutex);
 DEFINE_STATIC_KEY_FALSE(page_reporting_enabled);
 
+static int page_reporting_flush_set(const char *val,
+				    const struct kernel_param *kp)
+{
+	struct page_reporting_dev_info *prdev;
+	unsigned int value;
+	int err;
+
+	err = kstrtouint(val, 0, &value);
+	if (err)
+		return err;
+	if (value != 1)
+		return -EINVAL;
+
+	mutex_lock(&page_reporting_mutex);
+	prdev = rcu_dereference_protected(pr_dev_info,
+				lockdep_is_held(&page_reporting_mutex));
+	if (prdev) {
+		__page_reporting_request(prdev);
+		flush_delayed_work(&prdev->work);
+	}
+	mutex_unlock(&page_reporting_mutex);
+	return 0;
+}
+
+static const struct kernel_param_ops flush_ops = {
+	.set = page_reporting_flush_set,
+};
+module_param_cb(flush, &flush_ops, NULL, 0200);
+MODULE_PARM_DESC(flush, "Write 1 to trigger immediate page reporting");
+
 int page_reporting_register(struct page_reporting_dev_info *prdev)
 {
 	int err = 0;
-- 
MST

