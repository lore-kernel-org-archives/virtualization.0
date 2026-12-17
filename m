Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486791;
	b=pmwFoR6xCn4yO96Bw3r2eI4Oqoo9ne639IPXbV4pi4fNreeOWu/EStGHTiSC4KO65J90
	 +CRJKjf0oFqMpDMtZXvrk8ucuh+FC/LGi1mckYqtyRHzxenPgQ3D5dBn5cDGCQrMBWDiK
	 V0GTUc8IWR1rWU/3ggeqcHBWdomiFKBlOqAFZNzPZkJI4Ql9nH7tflC1TSIioL3XJD5w2
	 LCriWR8k+NYN80mhJdopScYxehi4SLoxcuZ8ZBAVcPzju4FxJI7iPayCR2Ajw2PJp+Png
	 vYf2y8PbPcchL1Q2yfDCy14/OPAf55nViSa57fQrOUqEiSZEllik1gc8FqzihZ4LjfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486791;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=1D00G4Tx8agilsLMuva1zoBthKnu3OsAVptzMOaD/pg=;
	b=j3UM7ua6u1RStDZyJSKl0akW/tD+ZyqFVImj6pxFrkwW07H3AA3/hvQyXNyXhO9w464A
	 Yuu6Jb77/Az9ZZEh4NT2a0OSCIdOyRe6lXRpGb8jP++uvK5znrlwIzaTF9O8YeR3a/mab
	 2By2wbhUKdAl5JkcngYq1SJe++OMcxvPlTjjs4cfFFJ9Y7JZjY/YBMw5JhR14Z1xC/kQC
	 lbRBVWFRF5BbXsdmbAeRV4drpqxXp9vkSRsvHSXmmgrf7Ftt5FbVdS16kE87uUL8exATG
	 0fP/TUQb/ehM2aIwowDysY0UsmOy9NvJI5PWqtIADn+VjWOFLSoIlQ3Akwkovl30kNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSymBIaq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD326606A320;
	Thu, 17 Dec 2026 05:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSymBIaq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B07E1F01577;
	Thu, 17 Dec 2026 05:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486791;
	bh=1D00G4Tx8agilsLMuva1zoBthKnu3OsAVptzMOaD/pg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NSymBIaqtXsLx+MeZ2Ukwpt98EcOCz+uB5cG0guUB1ncGbIYiKogotQiPdjgOI1/k
	 be0hhG3VV7BwGfVB3YIdMG6URDfRQbYQYHyc4rGVcFfztpZ7UgbrQgSU+2TzNqePtk
	 y4mESlHpatLhBnu0KHjvKe7lMbA+o36HSqF9TsjKDAQM+VYCzs5OXj5fs0s1Gh+TD7
	 aAe2+gaB3s5lVOxsEp3gEhLZLestWUXo/K+XthbVz5eepH9ZNy32aVpDkl8tHGR+wM
	 S3RmxjafIlC1boWXEizf+4jGixE9RU5vlfoSxogX7h+OJwANzMFxEUCFDVIl9R/MBH
	 K27wkuFbgE0Mw==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:44 -0600
Subject: [PATCH v3 01/14] drm/sysfs: add a dev_type attribute
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-amd-staging-drm-next-v3-1-d86f404866f2@kernel.org>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
In-Reply-To: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Zack Rusin <zack.rusin@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 David Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
 Gurchetan Singh <gurchetansingh@chromium.org>, 
 Chia-I Wu <olvaffe@gmail.com>, Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>, 
 Oded Gabbay <ogabbay@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: Mario Limonciello <superm1@kernel.org>, Lijo Lazar <lijo.lazar@amd.com>, 
 Ian Forbes <ian.forbes@broadcom.com>, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, virtualization@lists.linux.dev, 
 spice-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 nova-gpu@lists.linux.dev
X-Mailer: b4 0.16.0

Userspace has no generic way to tell whether a DRM or accel device is
integrated into the host SoC, discrete, or virtual.  A sysfs file can be
read directly by scripts and udev rules, while an IOCTL needs a program
to open the device and issue it.

Add a drm_dev_type enum and drm_dev_set_type() inline helper to
struct drm_device that drivers can set before registering the device,
and expose it as a read-only dev_type file on card, render, and accel
nodes.  It reads "integrated", "discrete", or "virtual".

The file is only present when a driver sets the type, so a driver that
has not been converted does not report a wrong answer.

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 Documentation/ABI/testing/sysfs-class-drm | 11 ++++++++
 drivers/gpu/drm/drm_sysfs.c               | 46 +++++++++++++++++++++++++++++++
 include/drm/drm_device.h                  | 42 ++++++++++++++++++++++++++++
 3 files changed, 99 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-class-drm b/Documentation/ABI/testing/sysfs-class-drm
index d23fed5e29a74..22c809a472e6f 100644
--- a/Documentation/ABI/testing/sysfs-class-drm
+++ b/Documentation/ABI/testing/sysfs-class-drm
@@ -6,3 +6,14 @@ Description:
 		used to display the boot sequence.  If a display connected to
 		the device was used to display the boot sequence the file will
 		be present and contain "1".
+
+What:		/sys/class/drm/.../dev_type
+What:		/sys/class/accel/.../dev_type
+Date:		March 2027
+Contact:	Linux DRI developers <dri-devel@vger.kernel.org>
+Description:
+		This file indicates the locality/kind of the device.  It
+		contains "integrated" (integrated into the host SoC),
+		"discrete" (discrete from the host SoC), or "virtual"
+		(virtual or software-emulated device).  The file is not
+		present if the driver does not report the device type.
diff --git a/drivers/gpu/drm/drm_sysfs.c b/drivers/gpu/drm/drm_sysfs.c
index 7b16d32b6ff65..4819ad847f8a7 100644
--- a/drivers/gpu/drm/drm_sysfs.c
+++ b/drivers/gpu/drm/drm_sysfs.c
@@ -543,8 +543,53 @@ static const struct attribute_group display_attr_group = {
 	.is_visible = boot_display_visible,
 };
 
+static ssize_t dev_type_show(struct device *dev, struct device_attribute *attr,
+			     char *buf)
+{
+	struct drm_minor *minor = dev_get_drvdata(dev);
+
+	switch (minor->dev->dev_type) {
+	case DRM_DEV_TYPE_INTEGRATED:
+		return sysfs_emit(buf, "integrated\n");
+	case DRM_DEV_TYPE_DISCRETE:
+		return sysfs_emit(buf, "discrete\n");
+	case DRM_DEV_TYPE_VIRTUAL:
+		return sysfs_emit(buf, "virtual\n");
+	default:
+		return -ENODEV;
+	}
+}
+static DEVICE_ATTR_RO(dev_type);
+
+static struct attribute *dev_type_attrs[] = {
+	&dev_attr_dev_type.attr,
+	NULL
+};
+
+static umode_t dev_type_visible(struct kobject *kobj, struct attribute *a,
+				int n)
+{
+	struct drm_minor *minor = dev_get_drvdata(kobj_to_dev(kobj));
+
+	if (minor->dev->dev_type == DRM_DEV_TYPE_UNKNOWN)
+		return 0;
+
+	return a->mode;
+}
+
+static const struct attribute_group dev_type_attr_group = {
+	.attrs = dev_type_attrs,
+	.is_visible = dev_type_visible,
+};
+
 static const struct attribute_group *card_dev_groups[] = {
 	&display_attr_group,
+	&dev_type_attr_group,
+	NULL
+};
+
+static const struct attribute_group *accel_dev_groups[] = {
+	&dev_type_attr_group,
 	NULL
 };
 
@@ -563,6 +608,7 @@ struct device *drm_sysfs_minor_alloc(struct drm_minor *minor)
 	if (minor->type == DRM_MINOR_ACCEL) {
 		minor_str = "accel%d";
 		accel_set_device_instance_params(kdev, minor->index);
+		kdev->groups = accel_dev_groups;
 	} else {
 		if (minor->type == DRM_MINOR_RENDER)
 			minor_str = "renderD%d";
diff --git a/include/drm/drm_device.h b/include/drm/drm_device.h
index 75f030d027ee4..8856195807a5d 100644
--- a/include/drm/drm_device.h
+++ b/include/drm/drm_device.h
@@ -67,6 +67,23 @@ enum switch_power_state {
 	DRM_SWITCH_POWER_DYNAMIC_OFF = 3,
 };
 
+/**
+ * enum drm_dev_type - kind of device a &drm_device drives
+ */
+enum drm_dev_type {
+	/** @DRM_DEV_TYPE_UNKNOWN: The driver does not report the device type. */
+	DRM_DEV_TYPE_UNKNOWN = 0,
+	/**
+	 * @DRM_DEV_TYPE_INTEGRATED: An integrated device on the host SoC, for
+	 * example an APU or SoC GPU/accelerator.
+	 */
+	DRM_DEV_TYPE_INTEGRATED,
+	/** @DRM_DEV_TYPE_DISCRETE: A discrete device separate from the host SoC. */
+	DRM_DEV_TYPE_DISCRETE,
+	/** @DRM_DEV_TYPE_VIRTUAL: A virtual or software-emulated device. */
+	DRM_DEV_TYPE_VIRTUAL,
+};
+
 /**
  * struct drm_device - DRM device structure
  *
@@ -105,6 +122,17 @@ struct drm_device {
 	 */
 	struct device *dma_dev;
 
+	/**
+	 * @dev_type:
+	 *
+	 * Whether the device is integrated, discrete, or virtual. Drivers that
+	 * know should set this via drm_dev_set_type() before calling
+	 * drm_dev_register(). It is exposed to userspace through the
+	 * "dev_type" sysfs attribute, which is hidden while this is
+	 * %DRM_DEV_TYPE_UNKNOWN.
+	 */
+	enum drm_dev_type dev_type;
+
 	/**
 	 * @managed:
 	 *
@@ -404,4 +432,18 @@ static inline struct device *drm_dev_dma_dev(struct drm_device *dev)
 	return dev->dev;
 }
 
+/**
+ * drm_dev_set_type - set the device type for a DRM device
+ * @dev: DRM device
+ * @type: device type to report
+ *
+ * Sets the device type reported through the "dev_type" sysfs attribute.
+ * Drivers should call this before drm_dev_register().
+ */
+static inline void drm_dev_set_type(struct drm_device *dev,
+				    enum drm_dev_type type)
+{
+	dev->dev_type = type;
+}
+
 #endif

-- 
2.53.0

