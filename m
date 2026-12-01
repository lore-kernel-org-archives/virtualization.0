Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146575;
	b=spbp6KoOeI+ootfHCU/IchGc+3JcyDpwCUPaQiepBNk3b4+l+6onl4k/QXdsc9gAaEJ3
	 4NWW6VdPIMcoIRy6RMBND6ZK2PMukiedqgtkw26O9r6o+6O1Yim+CHojzxpXbOOpJWl92
	 1Rz1f62z2Zgmh/cVyZae7oJS8ZqrVjgm3vNI47U8fpYramRn59Bos4oexbrYb306ATXem
	 9te6bM+AkmDrqRepB0llvCmldj1kbjWu5ZhX3ib0BV2x1grdP5UginNVyAOJaHEr4cg+j
	 qpJi3o7sZ2idZ3nSBlzk3gdHhreE81dRP5KjveRkM3fG5101EGfyriucinkv2bQxTew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TtUVm8IiIJE7CQNWKmOB0qvsNfpuHbfzL6NdHd8kWQ4=;
	b=lJ7B1TGaosW0xmdMvkRz+AYQ3iMGFx2ryYdVbOM5wSGbjpw8RyEu7bCjhDrWDqEozFki
	 XwFmcV/4HNN/MHYM76MqPdMoZIE0YzWoI1zCORJjX4uq8Ztyq93T24IqYGbO5s5QI0WLM
	 UnKObmsjt3WDDiYnDNcGsFV4LnQY5bYxpIlYzW/fUkYwOzBWhKZEffuSSTV99FjCO6ZHk
	 sKclck5HgarSl1xXL5TV8t8oH6yFY+Sf6RgAtitlPu7LRsUgKnze7wewYFxzUvBcLCYAC
	 OAfeeXDfsIgH7qZkDmo4zaNhcrFuV1cfP98Y9qkLPvDG3piTrxtbX7tJInbTkU08VhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H9nbzy8c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aOS1LLAY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB98606A6AA
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 17:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB98606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H9nbzy8c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aOS1LLAY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F756L1451740
	for <virtualization@lists.linux.dev>; Tue, 1 Dec 2026 17:36:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=TtUVm8IiIJE
	7CQNWKmOB0qvsNfpuHbfzL6NdHd8kWQ4=; b=H9nbzy8cocdHFUqNei8p6oETdbc
	tsYFBKy1DyMSLHKh5VpdDyDTeroDDWNMZ8HLTBDzVrLOI8/aOPxzGGMuwOEr9rYo
	9KUkJhD16XWf6rpSAEaVJcBJna91FFXCwgGpAd5o/NJ8LcmxRrOKaj0nxVNMm6qN
	iFNnOXEhFG2EE6n9RtLkeyhoamVp07J9J6Mb1BrzpHemwKNuL5/hD31D/Wmmphgg
	FytzToBZOKIcNKLfMnXyuwNQCQvXbmcAoKWb2Iznm/jZX69w0fQB6xRHSapJqCzV
	js+H1G/P7W4EKvESb8S3FHsi9I235b7hr6r1ORrqsa9JkyEE47gETwrTPWw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts3bev-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 17:36:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949dc497896so1182594685a.0
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 09:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796146572; x=1796751372; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtUVm8IiIJE7CQNWKmOB0qvsNfpuHbfzL6NdHd8kWQ4=;
        b=aOS1LLAYqM03w5u66HoDjkOcZIeV1OKianp5r6TMwVFMd3xPRiAOirZw+QM5L+yEhK
         zFFr/gYMrh+DzAEetuwom1aWpmZw3bPD3LliYmYmNUMe6KQOQCxLROPbbmqquUaJ5ksZ
         RndV0kUDDYOQiMqrQRwZDOHLRBVjb1wlMEZ55qs9txSPhAufwP4Owdzb1zq1xdA8sEHT
         1dPx9zdB5w8OPmyVFvsdSrd57FlFEB/6rXS4+XBUbqfIm4C5NN9WfIO6TH+dx6ACCcnp
         +D7CDqWSVln+loWp5jqPtQisaHZbVocVA0+pF5fmi7Vg8UZV2R6RpTFJh3vJ6YtOEpHf
         K18A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146572; x=1796751372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TtUVm8IiIJE7CQNWKmOB0qvsNfpuHbfzL6NdHd8kWQ4=;
        b=W+phzyc19DfT4/+Cg/4hsBHQMpCgSYoNEYHQA/zpoU8193YyocjkaiRA3ZSJChtE+g
         6Ez5oQOh5j/eYv7H6tfo7YtW6QQ54lFxM1U72XoeRQpMTBSQEVahOEbsYGeKdAtn0cRT
         Gv23ltCRilvoqs7NGPtKU3lsWOF6D+ZnqtLw5qdd1qZLldc3Pj/bIHvJhfTpjw7avwza
         90NDMnEbSSD92cV4TfMTsg0vJO46ti/N1Vpzh15iZ2siJFZJSPNnU3U08UpkvxswYF2l
         H2JULGSHBIFHKx3lTtt8a9Yih0dYAcVTpQi1hK1eTB+Rvxb1M6NJ9cN2xSCysSqEmAPD
         4Ccw==
X-Gm-Message-State: APuU4Z9x0afPN/2IlPFuq8Xz6JEuEgkM89gbs6k6UuwasP/xk5PeXZLj
	Ylu6+eu8Ydl7vMsAO4+GM/fByhQ9ovcL/nlOvSlPOEt6MzgAS9RBJTAYyjcq65B8ywKBxke1zOE
	POX9ozI2FxhLbU7GEaCs2vk/7zXYa45luC24MqNyQLlBa0Ri7dnn4I8InH6HYGO5NnWgAmg==
X-Gm-Gg: AZFdTZeHyRbXTFc0J5Gfi3qZoEVdjA36XCupRN2NGwohhIyjNr75DmwOUFh/KMmCYQ9
	vKaHBP4dx2GX2EqHFWh+Ryh/og2OOAVQw3LZC01b67so77G0KX+/CYiJyQEDvg+C/Pc8dL2LDHf
	Om7FoPtOi5Jqb3wBRiV1b+Ub5diceKl//HqqUwBBuMeQb8QW7HFMW6sRk2EvVLL+V9cElL7KSwl
	SBcH2UTsJLLeY5alC8DvgZPrjLxwy7vDdyzmmNSFlvJGhGeALj+WsmdiD9RQqFrHwBsaCkj0fJN
	KIUK8JgZ7nyY+okbS5INn1HB8ZoUnup45jsg0VqcRuILLnrZgLuyGmZ9cwKvq34Ag8zgLf3J/2y
	7Qg4wc2c7E1JrJjhiqm6nxN4U8UYwEkLTC5432Tl51eBbo6kqDJs71cyRIi6Rx6YuW1f3m2DsB4
	PjnRS8
X-Received: by 2002:a05:620a:29c5:b0:93f:2f37:2e5f with SMTP id af79cd13be357-949ba9e35b0mr6862594085a.30.1796146572356;
        Tue, 01 Dec 2026 09:36:12 -0800 (PST)
X-Received: by 2002:a05:620a:29c5:b0:93f:2f37:2e5f with SMTP id af79cd13be357-949ba9e35b0mr6862585085a.30.1796146571767;
        Tue, 01 Dec 2026 09:36:11 -0800 (PST)
Received: from QCOM-WFsSr66Fqw.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm339386455e9.0.2026.12.01.09.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:36:11 -0800 (PST)
From: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
To: "Michael S . Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: virtualization@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org, Eugenio Perez <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Vasilii Ianikeev <vasilii.ianikeev@oss.qualcomm.com>,
        Aiswarya Cyriac <aiswarya.cyriac@oss.qualcomm.com>,
        Anton Yakovlev <anton.yakovlev@oss.qualcomm.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
        Igor Skalkin <igor.skalkin@oss.qualcomm.com>
Subject: [RFC PATCH v2 7/7] virtio-usb: support a guest UDC name prefix from the bind event
Date: Tue,  1 Dec 2026 18:35:36 +0100
Message-ID: <6a4a46f93c39f4e6de4d81d62e41521b478772a9.1796144390.git.igor.skalkin@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
References: <20260924160907.145405-1-igor.skalkin@oss.qualcomm.com> <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX1hPsLdAtUEJK
 OHBlOrn2V0ZklkTHlxx8jAsT1dwJwvOd1UnVKwPbaRbpyy39WPY3K+7uga5hMK/AEtoO/R5gNvG
 u9Dakzq6zr3lwrGje001JY4SCkZj7Rjf7Gk0ya2qiwLM+uSFtUv8SHW8pGbZj9rzNDZve44QS0g
 paV5bIdUnXvV6w6eC0gitekmbRdhu9Bw3X3nRidyZVXGd0e3Ej6B7cdIYACWmsaNHBNIlfXaQKx
 uhmZHRSzC2BQHVJ0+bcqKXIKaliLR6578Qf0RBr/cIW3aTDaJOJnvYpqDj3drM9Csg4GK3ogfrZ
 VnG6bX21W0khknbbZjI1HC4FfqwGwwi9qjuy20x8zh3x4qpZsMw6ZE3eYlSj+p7o3Alblv7OsAO
 0Fv247xjmZeUMrJFQBDvWh9vQ0m+0s1IVt/t8/wrSvO35zN3R3KUD9wpMNIoFyBuLHsXwisfGtC
 cWB2JbLQt41QHm5tGAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfXyDdNrtnr1Fm8
 s8ZrzWbQZ/t615iNW5AxGtbykUE4gviShywbPxb2iKwBk6a1aeKtMD3+ZlRExnvfS3xjGAA2fVj
 VXKLAnCBUXpS19/plYdmZ0/Ovvs9kdc=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0f058d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=CuinUPPoDi4M3SHEpdwA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: S1mbnYsq0fQLlK_u3SFIRz6NVgicf5-8
X-Proofpoint-GUID: S1mbnYsq0fQLlK_u3SFIRz6NVgicf5-8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010070

Let the host backend supply a name prefix for a port's UDC parent
platform_device via the bind event, instead of always using the
generic GADGET_NAME. When present, the prefix is used verbatim as
the parent device's name and the gadget name becomes
"<prefix>_p<port>"; when empty, behavior is unchanged.

Signed-off-by: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
---
 drivers/usb/virtio_usb/device.c | 47 +++++++++++++++++++++++++++------
 include/uapi/linux/virtio_usb.h |  4 ++-
 2 files changed, 42 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/virtio_usb/device.c b/drivers/usb/virtio_usb/device.c
index 0d44cb1dce6e..d6fc1cc19713 100644
--- a/drivers/usb/virtio_usb/device.c
+++ b/drivers/usb/virtio_usb/device.c
@@ -1481,11 +1481,26 @@ static int virtio_usb_dc_get_endpoint_info(struct virtio_usb_dc *vudc)
 	return rc;
 }
 
-static int virtio_usb_dc_parent_create(struct virtio_usb_dc *vudc)
+static int virtio_usb_dc_parent_create(struct virtio_usb_dc *vudc,
+				       const unsigned char *udc_prefix)
 {
+	size_t prefix_len;
+	char *parent_name;
 	int rc;
 
-	vudc->pdev = platform_device_alloc(GADGET_NAME, vudc->port);
+	prefix_len = strnlen((const char *)udc_prefix,
+			     VIRTIO_USB_UDC_NAME_PREFIX_MAX);
+	if (prefix_len) {
+		parent_name = kasprintf(GFP_KERNEL, "%.*s", (int)prefix_len,
+					(const char *)udc_prefix);
+	} else {
+		parent_name = kstrdup(GADGET_NAME, GFP_KERNEL);
+	}
+	if (!parent_name)
+		return -ENOMEM;
+
+	vudc->pdev = platform_device_alloc(parent_name, vudc->port);
+	kfree(parent_name);
 	if (!vudc->pdev)
 		return -ENOMEM;
 
@@ -1568,6 +1583,7 @@ static void virtio_usb_dc_event_process(struct virtio_usb_event *event)
 	switch (le32_to_cpu(evt->code)) {
 	case VIRTIO_USB_EVT_DEV_BIND: {
 		u8 max_speed;
+		size_t udc_prefix_len;
 
 		if (vudc->registered) {
 			dev_err(&vusb->vdev->dev,
@@ -1594,7 +1610,8 @@ static void virtio_usb_dc_event_process(struct virtio_usb_event *event)
 			break;
 		}
 		if (!vudc->pdev) {
-			rc = virtio_usb_dc_parent_create(vudc);
+			rc = virtio_usb_dc_parent_create(
+				vudc, bind_evt->udc_name_prefix);
 			if (rc) {
 				dev_err(&vusb->vdev->dev,
 					"Failed to create UDC parent device\n");
@@ -1603,8 +1620,18 @@ static void virtio_usb_dc_event_process(struct virtio_usb_event *event)
 				break;
 			}
 		}
-		vudc->gadget.name =
-			kasprintf(GFP_KERNEL, "%s_%d", GADGET_NAME, port_id);
+		udc_prefix_len =
+			strnlen((const char *)bind_evt->udc_name_prefix,
+				VIRTIO_USB_UDC_NAME_PREFIX_MAX);
+		if (udc_prefix_len) {
+			vudc->gadget.name = kasprintf(
+				GFP_KERNEL, "%.*s_p%d", (int)udc_prefix_len,
+				(const char *)bind_evt->udc_name_prefix,
+				port_id);
+		} else {
+			vudc->gadget.name = kasprintf(GFP_KERNEL, "%s_%d",
+						      GADGET_NAME, port_id);
+		}
 		if (!vudc->gadget.name) {
 			rc = -ENOMEM;
 			kfree(vudc->veps);
@@ -1627,7 +1654,6 @@ static void virtio_usb_dc_event_process(struct virtio_usb_event *event)
 			break;
 		}
 
-		//vudc->gadget.dev.init_name = gadget_name;
 		vudc->gadget.dev.parent = &vudc->pdev->dev;
 		rc = usb_add_gadget_udc(&vudc->pdev->dev, &vudc->gadget);
 		if (rc) {
@@ -1770,11 +1796,16 @@ int virtio_usb_dc_event_populate(struct virtio_usb *vusb)
 {
 	struct virtio_usb_queue *evt_queue =
 		&vusb->vqueues[vusb->dev_vq_base + VIRTIO_USB_VQ_EVENT_IDX];
+	size_t evt_size;
 	struct virtio_usb_event *events;
 	int rc;
 
-	events = virtio_usb_events_alloc(vusb, evt_queue,
-					 sizeof(struct virtio_usb_dev_event));
+	evt_size = max_t(size_t, sizeof(struct virtio_usb_dev_event),
+			 sizeof(struct virtio_usb_dev_setup_event));
+	evt_size = max_t(size_t, evt_size,
+			 sizeof(struct virtio_usb_dev_bind_event));
+
+	events = virtio_usb_events_alloc(vusb, evt_queue, evt_size);
 
 	if (!events)
 		return -ENOMEM;
diff --git a/include/uapi/linux/virtio_usb.h b/include/uapi/linux/virtio_usb.h
index 238052b4f0a9..d3199cbd7d10 100644
--- a/include/uapi/linux/virtio_usb.h
+++ b/include/uapi/linux/virtio_usb.h
@@ -193,6 +193,8 @@ struct virtio_usb_dev_ep_info {
 #define VIRTIO_USB_EVT_DEV_RESUME 5
 #define VIRTIO_USB_EVT_DEV_UNBIND 6
 
+#define VIRTIO_USB_UDC_NAME_PREFIX_MAX 64
+
 struct virtio_usb_dev_event {
 	__le32 code; /* VIRTIO_USB_EVT_DEV_XXX */
 	__le16 port; /* Device ID */
@@ -204,7 +206,7 @@ struct virtio_usb_dev_bind_event {
 	__le32 code; /* VIRTIO_USB_EVT_DEV_BIND */
 	__le16 port; /* Device ID */
 	__u8 max_speed; /* enum usb_device_speed */
-	__u8 padding[9];
+	__u8 udc_name_prefix[VIRTIO_USB_UDC_NAME_PREFIX_MAX];
 };
 
 /* VIRTIO_USB_EVT_DEV_SETUP */
-- 
2.49.0

